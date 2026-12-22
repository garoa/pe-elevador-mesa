# Pé elevador para mesa (impressão 3D, paramétrico)

Pés impressos em 3D para elevar uma mesa. O pé redondo da mesa encaixa num furo de Ø 45 mm (pé de 44 mm + 1 mm de margem), dentro de um copo com borda de Ø 60 mm. A base é mais larga, para dar estabilidade. O modelo foi feito em [OpenSCAD](https://openscad.org/) e todas as medidas são parâmetros.

| Versão baixa (30 mm) | Versão alta (100 mm) |
|---|---|
| ![30 mm](preview_30mm.png) | ![100 mm](preview_100mm.png) |

## Arquivos

| Arquivo | Descrição |
|---|---|
| `pe_mesa.scad` | Modelo paramétrico |
| `pe_mesa_30mm.stl` | Versão baixa: 30 mm de altura, base Ø 80 mm, encaixe de 12 mm |
| `pe_mesa_100mm.stl` | Versão alta: 100 mm de altura, base Ø 90 mm, encaixe de 25 mm |
| `teste_encaixe.stl` | Anel de 5 mm para testar a folga antes de imprimir a peça inteira |

## Geometria

- **Corpo:** cone truncado, da base (Ø 80–90 mm) ao topo (Ø 60 mm).
- **Encaixe:** furo de Ø 45 mm (pé de 44 mm + 1 mm de margem), com parede de ~7,5 mm.
- **Chanfro de entrada** na boca do copo, para o pé entrar com facilidade.
- **Chanfro na base**, que compensa o "pé de elefante" da primeira camada.
- **Rebaixo opcional** na base, para colar feltro ou borracha.

> **Atenção à altura:** `altura_total` é a altura da peça inteira, e não quanto a mesa sobe.
> Elevação da mesa = `altura_total` − `prof_encaixe`.
> Exemplos: a versão de 30 mm eleva 18 mm e a de 100 mm eleva 75 mm. Para elevar exatamente 30 mm, use `altura_total = 42`.

## Parâmetros

Abra `pe_mesa.scad` no OpenSCAD e use o painel **Customizer** (*Window → Customizer*). Depois, F6 para renderizar e exporte o STL.

| Parâmetro | Padrão | Descrição |
|---|---|---|
| `altura_total` | 30 | Altura total da peça (mm) |
| `prof_encaixe` | 12 | Profundidade do copo (mm) |
| `diam_pe_mesa` | 45 | Diâmetro do furo do encaixe (pé de 44 mm + 1 mm de margem) |
| `folga` | 0 | Folga extra somada ao diâmetro (use 0,4–0,8 se medir o pé sem margem) |
| `diam_topo` | 60 | Diâmetro externo no topo |
| `diam_base` | 80 | Diâmetro da base |
| `altura_rodape` | 4 | Trecho cilíndrico da base antes do cone |
| `chanfro_entrada` | 1.5 | Chanfro na boca do copo |
| `chanfro_base` | 0.8 | Chanfro na base |
| `diam_feltro` | 0 | Diâmetro do rebaixo para feltro (0 = sem rebaixo; ex.: 70) |
| `prof_feltro` | 1.0 | Profundidade do rebaixo |
| `modo_teste` | false | `true` gera só o anel de teste de encaixe |

Também dá para gerar pela linha de comando:

```sh
# versão baixa
openscad -o pe_mesa_30mm.stl pe_mesa.scad

# versão alta
openscad -o pe_mesa_100mm.stl -D altura_total=100 -D prof_encaixe=25 \
  -D diam_base=90 -D altura_rodape=5 pe_mesa.scad

# anel de teste de encaixe
openscad -o teste_encaixe.stl -D modo_teste=true pe_mesa.scad
```

## Resistência

A carga alvo é **40 kg distribuídos em 4 pés**, ou seja, ~10 kg (~100 N) por pé.

Essa força se espalha por uma área de ~15 cm² (círculo de Ø 44 mm), o que dá uma tensão de ~0,05 MPa. O PETG aguenta mais de 40 MPa em compressão, então a margem é de centenas de vezes, mesmo com alguém se apoiando na mesa.

O ponto crítico não é a compressão. Na versão alta, o risco é a **força lateral** (mesa empurrada), que tende a separar as camadas. Por isso a configuração abaixo dá prioridade a paredes grossas e boa adesão entre camadas, e não a muito preenchimento. Um encaixe mais fundo (25–30 mm) também ajuda a segurar o balanço lateral.

## Configuração de impressão (PETG)

| Parâmetro | Versão 30 mm | Versão 100 mm |
|---|---|---|
| Preenchimento | 25–30% | 40% |
| Padrão | Gyroid (ou cubic) | Gyroid |
| Paredes (perímetros) | 4 | 5–6 |
| Camadas topo/fundo | 5 / 5 | 6 / 6 |
| Altura de camada | 0,2 mm | 0,2 mm |
| Bico / mesa | 235–245 °C / 75–80 °C | idem |
| Ventoinha | 30–50% | 30–40% |
| Brim | não precisa | opcional, 5 mm |

- **Orientação:** base na mesa, copo para cima. Não precisa de suporte.
- **Ventoinha baixa:** no PETG, menos ventilação melhora a adesão entre camadas.
- **Gyroid:** tem resistência parecida em todas as direções e imprime sem colisões do bico.

## Passo a passo

1. Meça o pé da mesa com paquímetro e ajuste `diam_pe_mesa` (o padrão, 45 mm, é o pé de 44 mm + 1 mm de margem).
2. Imprima o `teste_encaixe.stl` e, se precisar, ajuste `folga` até o encaixe ficar justo, mas sem forçar.
3. Gere o STL final e imprima 4 unidades.
4. Opcional: cole feltro ou borracha na base (use `diam_feltro = 70` para criar o rebaixo).
