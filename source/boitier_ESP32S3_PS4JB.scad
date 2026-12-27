// =============================================================
// Boitier ESP32-S3-DevKitC-1 (N16R8, CH340C, 2x USB-C) - PS4 JB
// Sans broches, sans antenne externe, sans soudure.
// Base: ancien projet case.scad (fermeture clip fond + couvercle conservee).
// Nouveautes: boutons RST/BOOT par appui sur le couvercle (languette
// flexible + plongeur conique), logo, ventilation hexagonale (1+8),
// hauteur reduite, ouvertures USB-C plus larges pour cables.
// PLA, buse 0.4, couches 0.2. Pieces a plat, sans supports.
// =============================================================

part = "assembly"; // "bottom" | "lid" | "assembly" | "cutaway"

$fn = 64;
eps = 0.01;

// ---------- Carte ----------
pcb_w        = 28.0;
pcb_l        = 57.0;      // corps du PCB SANS antenne (axe Y : antenne = +Y, USB = -Y)
ant_len      = 6.3;       // antenne depasse du PCB : 63.3 - 57 = 6.3 mm
ant_w        = 18.0;      // largeur de l'antenne, centree
pcb_t        = 1.61;
below_h      = 0.5;
usb_total_h  = 4.0;       // dessous PCB -> haut des ports USB-C
usb_h        = 3.1;       // hauteur du port USB-C
usb_pitch    = 11.5;

// Boutons (image 1) : distance depuis le bord antenne
rst_from_ant  = 23;
boot_from_ant = 28;
btn_edge      = 7.3;      // distance bord lateral PCB -> boutons (a verifier)
btn_side      = 1;        // +1 = cote +X, -1 = cote -X
btn_use_d     = 1.0;      // zone d'appui utile
btn_h         = 1.5;      // hauteur bouton au-dessus du PCB (a verifier)

// LED RGB : visible dans l'un des hexagones EXTERIEURS (pas le central)
led_x         = 3.5;      // decalage lateral de la LED par rapport au centre (a verifier)
led_from_usb  = 22;       // distance LED -> bord USB du PCB (a verifier)

// ---------- Boitier ----------
wall         = 2.0;
floor_t      = 1.6;
lid_t        = 1.6;
clr          = 0.5;
pin_clr      = 0.0;
lid_gap      = 2.0;       // jeu entre haut des USB-C et dessous du couvercle (hauteur totale ~9.7 mm, max 10)
corner_r     = 2.5;
cav_r        = 0.6;

// Ouvertures USB-C (port + marge pour cable)
usb_open_w   = 10.4;
usb_open_h   = 4.8;
usb_corner_r = 1.5;

ledge_d      = 2.4;
stop_w       = 2.5;
stop_x       = 12.9;      // appuis dans les coins, hors zone antenne (|x| > 11.65)
ant_air      = 4.5;       // vide libre au-dela de la pointe de l'antenne (cote +Y)
ant_clear    = ant_len + ant_air;   // longueur ajoutee a la cavite pour l'antenne
eject_d      = 11.0;
eject_x      = 0;
eject_y      = 0;

// Texte lateral
add_side_text  = true;
side_text_str  = "PS4 JB";
side_text_size = 6.0;
side_text_depth= 0.5;
side_text_y    = 0.0;   // centre sur la longueur


// ---------- Boutons (couvercle) ----------
tab_w        = 3.0;       // largeur languette (axe Y)
tab_slot     = 0.6;       // largeur des fentes
tab_t        = 0.8;       // epaisseur flexible de la languette
tab_x_out    = 4.6;       // longueur languette depuis le centre du bouton vers la paroi
tab_r        = 1.0;       // rayon des coins de la languette
plg_base     = 4.0;       // plongeur : base
plongeur_pointe = 1.5;    // plongeur : pointe plate
plg_rest     = 0.3;       // jeu au repos
cap_d        = 2.8;       // pastille d'appui sur le dessus
cap_h        = 0.3;
cap_r        = 0.5;       // rayon d'arrondi du bord de la pastille

// ---------- Logo ----------
use_svg      = true;      // true + logo_file pour ton SVG PlayStation
logo_file    = "playstation.svg";
logo_size    = 18;       // largeur du logo
logo_depth   = 0.6;
logo_from_ant= 9;         // centre du logo depuis bord antenne

// ---------- Ventilation hexagonale : 1 centre + 8 autour ----------
hex_s        = 2.2;       // cote des 8 hexagones exterieurs (tous egaux)
hex_s_center = 3.6;       // cote de l'hexagone central (plus grand)
hex_ring_r   = 7.2;       // rayon du cercle des 8 hexagones
hex_n        = 8;

// ---------- Fermeture (inchangee) ----------
skirt_t      = 1.6;
skirt_h      = 2.6;
skirt_clr    = 0.35;
rib_r        = 0.4;
snap_ys      = [-15, 15];
snap_l       = 10.0;
snap_ridge_r = 0.7;
snap_groove_r= 0.85;

// ---------- Calcules ----------
hold_clr     = 0.1;       // jeu pastille de maintien / PCB
hold_d       = 1.8;       // diametre des pastilles de maintien
cav_w    = pcb_w + 2*clr;
pcb_cy   = -ant_clear/2;                 // centre Y du PCB (decale vers l'avant)
cav_l    = pcb_l + 2*clr + ant_clear;
pcb_rear = pcb_cy + pcb_l/2;            // bord antenne du PCB
pcb_front= pcb_cy - pcb_l/2;            // bord USB du PCB
well_h   = below_h + pin_clr;
pcb_top  = well_h + pcb_t;
usb_top_z= well_h + usb_total_h;
rim_z    = usb_top_z + lid_gap;
above_clear = rim_z - pcb_top;
out_w    = cav_w + 2*wall;
out_l    = cav_l + 2*wall;
front_f  = -cav_l/2 - wall;
in_l     = cav_l;

usb_hole_z_center = usb_top_z - usb_h/2;
side_text_z = (rim_z - floor_t)/2;   // texte lateral centre en hauteur

btn_x    = btn_side * (pcb_w/2 - btn_edge);
btns     = [pcb_rear - rst_from_ant, pcb_rear - boot_from_ant];   // Y des boutons
plg_len  = rim_z - pcb_top - btn_h - plg_rest;
led_y    = pcb_front + led_from_usb;
// un hexagone de l'anneau est place pile sur la LED ; le motif reste centre en largeur
vent_a0  = acos(max(-1, min(1, led_x / hex_ring_r)));
vent_cy  = led_y - hex_ring_r * sin(vent_a0);
// logo centre entre le bord du bouton RST (cote antenne) et le bord arriere du couvercle
rst_edge_y = btns[0] + tab_w/2 + tab_slot;
logo_y   = (rst_edge_y + out_l/2) / 2;

module rbox(x, y, h, r) {
    linear_extrude(h)
        offset(r=r) offset(delta=-r)
            square([x, y], center=true);
}

module diamond_prism(len) {
    rotate([90,0,0]) cylinder(h=len, r1=1, r2=1, center=true, $fn=4);
}

module usb_hole(len) {
    linear_extrude(height = len)
        offset(r = usb_corner_r) offset(delta = -usb_corner_r)
            square([usb_open_w, usb_open_h], center=true);
}

module hex(s, h) { cylinder(h=h, r=s, $fn=6); }

// =============================================================
module bottom_shell() {
    difference() {
        translate([0,0,-floor_t]) rbox(out_w, out_l, floor_t + rim_z, corner_r);
        rbox(cav_w, cav_l, rim_z + eps, cav_r);

        // Ouvertures USB-C avec border radius
        for (s = [-1, 1]) {
            translate([s * usb_pitch/2, front_f - eps, usb_hole_z_center])
                rotate([-90, 0, 0])
                    linear_extrude(height = wall + clr + 2*eps)
                        offset(r = usb_corner_r) offset(delta = -usb_corner_r)
                            square([usb_open_w, usb_open_h], center=true);
        }

        translate([eject_x, eject_y, -floor_t - eps])
            cylinder(h = floor_t + 2*eps, d = eject_d);

        for (s = [-1,1], gy = snap_ys)
            translate([s*cav_w/2, gy, rim_z - skirt_h + 1.2])
                scale([snap_groove_r, 1, snap_groove_r])
                    diamond_prism(snap_l + 2);

        if (add_side_text) {
            translate([-out_w/2, side_text_y, side_text_z])
                rotate([90, 0, 90])
                    linear_extrude(side_text_depth)
                        mirror([1, 0, 0])
                            text(side_text_str, size = side_text_size,
                                 halign = "center", valign = "center",
                                 font = "Liberation Sans:style=Bold");
        }
    }
    translate([-cav_w/2, -cav_l/2, 0]) cube([cav_w, ledge_d, well_h]);
    // Appuis sous le PCB dans les coins arriere (hors zone antenne |x| < ant_w/2)
    // + petit arret derriere le PCB (limite le glissement), sans toucher l'antenne
    for (s = [-1,1]) {
        translate([s*stop_x - stop_w/2, pcb_rear - 3.0, -eps])
            cube([stop_w, 3.0, well_h + eps]);
        translate([s*stop_x - stop_w/2, pcb_rear + 0.3, -eps])
            cube([stop_w, 1.0, pcb_top + eps]);
    }
}

// =============================================================
module lid_base() {
    translate([0,0,rim_z]) rbox(out_w, out_l, lid_t, corner_r);
    sw = cav_w - 2*skirt_clr;
    sl = in_l  - 2*skirt_clr;
    difference() {
        translate([0,0,rim_z - skirt_h]) rbox(sw, sl, skirt_h + eps, cav_r);
        translate([0,0,rim_z - skirt_h - eps])
            rbox(sw - 2*skirt_t, sl - 2*skirt_t, skirt_h + 3*eps, cav_r);
        // encoches dans la jupe face aux trous USB-C : la jupe ne gene plus
        for (s = [-1, 1])
            translate([s * usb_pitch/2, -cav_l/2 - eps, usb_hole_z_center])
                rotate([-90, 0, 0]) usb_hole(skirt_clr + skirt_t + 1.5);
    }
    for (s = [-1,1], gy = snap_ys)
        translate([s*sw/2, gy, rim_z - skirt_h + 1.2])
            scale([snap_ridge_r, 1, snap_ridge_r])
                diamond_prism(snap_l);
    for (s = [-1,1], ry = [-cav_l*0.42, cav_l*0.42])
        translate([s*(sw/2), ry, rim_z - skirt_h])
            cylinder(h = skirt_h, r = rib_r);
}

// Languette arrondie : bout semi-circulaire concentrique au bouton, coins arrondis
module tab_2d() {
    offset(r = tab_r) offset(delta = -tab_r)
        union() {
            circle(d = tab_w);
            translate([0, -tab_w/2]) square([tab_x_out, tab_w]);
        }
}

module tab_cuts() {
    xb = tab_x_out - 1.6;      // fin des fentes (zone d'ancrage ensuite)
    mirror([btn_side < 0 ? 1 : 0, 0, 0]) {
        // fente suivant le contour de la languette
        translate([0, 0, rim_z - eps])
            linear_extrude(lid_t + 2*eps)
                intersection() {
                    difference() { offset(r = tab_slot) tab_2d(); tab_2d(); }
                    translate([-20, -20]) square([20 + xb, 40]);
                }
        // amincissement de la languette par le dessus
        translate([0, 0, rim_z + tab_t])
            linear_extrude(lid_t - tab_t + eps) tab_2d();
    }
}

// Pastille d'appui arrondie (bord arrondi)
module cap() {
    hh = lid_t - tab_t + cap_h;
    translate([0, 0, rim_z + tab_t - eps])
        rotate_extrude()
            intersection() {
                translate([0, 0]) square([cap_d/2, hh + eps]);
                offset(r = cap_r) offset(delta = -cap_r)
                    translate([-cap_d/2, 0]) square([cap_d, hh + eps]);
            }
}

module lid_cuts_all() {
    // boutons
    for (by = btns) translate([btn_x, by, 0]) tab_cuts();

    // ventilation hexagonale : 1 centre + 8 autour
    translate([0, vent_cy, rim_z - eps]) {
        hex(hex_s_center, lid_t + 2*eps);
        for (i = [0 : hex_n - 1])
            rotate([0, 0, vent_a0 + i*360/hex_n])
                translate([hex_ring_r, 0, 0]) hex(hex_s, lid_t + 2*eps);
    }

    // logo grave
    translate([0, logo_y, rim_z + lid_t - logo_depth])
        linear_extrude(logo_depth + eps) {
            if (use_svg) resize([logo_size, 0], auto = true) import(logo_file, center = true);
            else text("PS", size = logo_size*0.7, halign = "center",
                      valign = "center", font = "Liberation Sans:style=Bold");
        }
}

module lid_cuts() {
    union() {
        difference() { lid_base(); lid_cuts_all(); }
        // plongeurs coniques + pastilles
        for (by = btns) translate([btn_x, by, 0]) {
            translate([0, 0, rim_z - plg_len])
                cylinder(h = plg_len + eps, d1 = plongeur_pointe, d2 = plg_base);
            cap();
        }
        // pastilles de maintien du PCB (aux 4 coins, sur les butees/rebord)
        for (sx = [-1, 1], p = [[stop_x, pcb_rear - 1.6], [stop_x, pcb_front + 1.1]])
            translate([sx*p[0], p[1], pcb_top + hold_clr])
                cylinder(h = rim_z - pcb_top - hold_clr + eps, d = hold_d);
    }
}

// =============================================================
if (part == "bottom") bottom_shell();
if (part == "lid")
    rotate([180,0,0]) translate([0,0,-(rim_z + lid_t)]) lid_cuts();
if (part == "assembly") {
    bottom_shell();
    color("lightsteelblue") lid_cuts();
}
if (part == "cutaway")
    difference() {
        union() { bottom_shell(); color("lightsteelblue") lid_cuts(); }
        translate([-usb_pitch/2, -100, -50]) cube([100, 200, 100]);
    }
