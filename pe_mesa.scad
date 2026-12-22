// ============================================================
//  Pé elevador para mesa — paramétrico (OpenSCAD)
//  Material: PETG   |   Carga alvo: 40 kg em 4 pés (10 kg/pé)
//  Imprimir com a base para baixo e o encaixe para cima (sem suportes).
// ============================================================

/* [Versão] */
// Altura total da peça (mm). 30 = versão baixa, 100 = versão alta
altura_total   = 30;   // [20:5:150]
// Profundidade do copo onde o pé da mesa encaixa (mm)
prof_encaixe   = 12;   // [8:1:40]

/* [Pé da mesa] */
// Diâmetro do furo do encaixe, já com margem (pé de 44 mm + 1 mm de margem)
diam_pe_mesa   = 45;
// Folga extra no diâmetro (0 = a medida acima já tem margem)
folga          = 0;

/* [Corpo] */
// Diâmetro externo no topo (a "borda" de 6 cm)
diam_topo      = 60;
// Diâmetro da base (mais larga = mais estável)
diam_base      = 80;
// Altura do trecho cilíndrico da base antes do cone (mm)
altura_rodape  = 4;
// Chanfro de entrada no copo (facilita encaixar)
chanfro_entrada = 1.5;
// Chanfro na base (compensa "elephant foot")
chanfro_base   = 0.8;

/* [Feltro / borracha (opcional)] */
// Diâmetro do rebaixo para colar feltro/borracha (0 = sem rebaixo)
diam_feltro    = 0;
// Profundidade do rebaixo (mm)
prof_feltro    = 1.0;

/* [Teste de encaixe] */
// true = imprime só um anel fino para testar a folga antes da peça final
modo_teste     = false;

$fn = 160;

// ------------------------------------------------------------
diam_furo = diam_pe_mesa + folga;
assert(prof_encaixe < altura_total - 5, "Deixe pelo menos 5 mm de fundo sob o encaixe");
assert(diam_topo - diam_furo >= 6, "Parede do encaixe fina demais (mín. ~3 mm por lado)");

module corpo() {
    rotate_extrude()
        polygon([
            [0, 0],
            [diam_base/2 - chanfro_base, 0],
            [diam_base/2, chanfro_base],
            [diam_base/2, altura_rodape],
            [diam_topo/2, altura_total],
            [0, altura_total]
        ]);
}

module encaixe() {
    // copo
    translate([0, 0, altura_total - prof_encaixe])
        cylinder(d = diam_furo, h = prof_encaixe + 1);
    // chanfro de entrada
    translate([0, 0, altura_total - chanfro_entrada])
        cylinder(d1 = diam_furo, d2 = diam_furo + 2*chanfro_entrada,
                 h = chanfro_entrada + 0.01);
}

module rebaixo_feltro() {
    if (diam_feltro > 0)
        translate([0, 0, -0.01]) cylinder(d = diam_feltro, h = prof_feltro + 0.01);
}

module pe() {
    difference() {
        corpo();
        encaixe();
        rebaixo_feltro();
    }
}

module anel_teste() {
    difference() {
        cylinder(d = diam_topo, h = 5);
        translate([0, 0, -1]) cylinder(d = diam_furo, h = 7);
    }
}

if (modo_teste) anel_teste(); else pe();
