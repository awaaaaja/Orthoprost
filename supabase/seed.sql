-- seed.sql — Data price list dari "price list sph.pdf" (Ade Orthoprost)
-- 5 kategori, 15 subkategori, 66 produk. Idempotent (ON CONFLICT DO NOTHING).

-- == KATEGORI ==
insert into categories (slug, name, display_order) values
  ('upper-extremity-orthosis', 'Upper Extremity Orthosis', 1),
  ('lower-extremity-orthosis', 'Lower Extremity Orthosis', 2),
  ('orthosis-spinal', 'Orthosis Spinal', 3),
  ('prosthesis', 'Prosthesis', 4),
  ('mobility-aids', 'Mobility Aids', 5)
on conflict (slug) do nothing;

-- == SUBKATEGORI ==
insert into subcategories (category_id, slug, name, display_order)
select id, 'sewho', 'Shoulder Elbow Wrist Hand Orthosis / SEWHO', 1
from categories where slug = 'upper-extremity-orthosis'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'who', 'Wrist Hand Orthosis / WHO', 2
from categories where slug = 'upper-extremity-orthosis'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'so', 'Shoulder Orthosis / SO', 3
from categories where slug = 'upper-extremity-orthosis'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'ho', 'Hand Orthosis / HO', 4
from categories where slug = 'upper-extremity-orthosis'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'hkafo', 'Hip Knee Ankle Foot Orthosis / HKAFO', 1
from categories where slug = 'lower-extremity-orthosis'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'kafo', 'Knee Ankle Foot Orthosis / KAFO', 2
from categories where slug = 'lower-extremity-orthosis'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'afo', 'Ankle Foot Orthosis / AFO', 3
from categories where slug = 'lower-extremity-orthosis'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'fo', 'Foot Orthosis / FO', 4
from categories where slug = 'lower-extremity-orthosis'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'ko', 'Knee Orthosis / KO', 5
from categories where slug = 'lower-extremity-orthosis'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'tlso', 'Thoraco Lumbo Sacral Orthosis / TLSO', 1
from categories where slug = 'orthosis-spinal'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'lso', 'Lumbo Sacral Orthosis / LSO', 2
from categories where slug = 'orthosis-spinal'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'co', 'Cervical Orthosis / CO', 3
from categories where slug = 'orthosis-spinal'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'upper-extremity-prosthesis', 'Upper Extremity Prosthesis', 1
from categories where slug = 'prosthesis'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'lower-extremity-prosthesis', 'Lower Extremity Prosthesis', 2
from categories where slug = 'prosthesis'
on conflict (category_id, slug) do nothing;

insert into subcategories (category_id, slug, name, display_order)
select id, 'mobility-aids', 'Mobility Aids', 1
from categories where slug = 'mobility-aids'
on conflict (category_id, slug) do nothing;

-- == PRODUK ==
-- UPPER EXTREMITY ORTHOSIS > SEWHO
insert into products (subcategory_id, name, price, material, display_order)
select id, 'Dynamic SEWHO (Brace)', 3500000, 'Dural Alumunium + Steinless', 1
from subcategories where slug = 'sewho';

-- UPPER EXTREMITY ORTHOSIS > WHO
insert into products (subcategory_id, name, price, material, display_order)
select id, 'Cock Up Splint Anak', 600000, 'Poly Propelene', 1
from subcategories where slug = 'who';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Cock Up Splint Dewasa', 1200000, 'Poly Propelene', 2
from subcategories where slug = 'who';

-- UPPER EXTREMITY ORTHOSIS > SO
insert into products (subcategory_id, name, price, material, display_order)
select id, 'Shoulder Shaddle Support', 300000, 'Spon Busa/Leather/Elastis', 1
from subcategories where slug = 'so';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Shoulder Sling', 200000, 'Spon Busa/Leather/Elastis', 2
from subcategories where slug = 'so';

-- UPPER EXTREMITY ORTHOSIS > HO
insert into products (subcategory_id, name, price, material, display_order)
select id, 'Mallet Finger', 150000, 'Orthoplast/PVC', 1
from subcategories where slug = 'ho';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Hand Support / Hand Splint', 400000, 'Elastis', 2
from subcategories where slug = 'ho';

-- LOWER EXTREMITY ORTHOSIS > HKAFO
insert into products (subcategory_id, name, price, material, display_order)
select id, 'HKAFO with Hip Stability (Ring Lock) / Kids', 2500000, 'Dural Aluminium', 1
from subcategories where slug = 'hkafo';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'HKAFO with Hip Stability (Ring Lock) Adult', 5500000, 'Dural Aluminium + PP', 2
from subcategories where slug = 'hkafo';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Abduction Brace', 3500000, 'Dural Aluminium + PP', 3
from subcategories where slug = 'hkafo';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'BackSlap Kids (1 Set)', 450000, 'Dural Aluminium', 4
from subcategories where slug = 'hkafo';

-- LOWER EXTREMITY ORTHOSIS > KAFO
insert into products (subcategory_id, name, price, material, display_order)
select id, 'KAFO (Ring Lock) Adult', 4500000, 'Dural Aluminium', 1
from subcategories where slug = 'kafo';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'KAFO (Ring Lock) Kids', 2500000, 'Dural Aluminium', 2
from subcategories where slug = 'kafo';

-- LOWER EXTREMITY ORTHOSIS > AFO
insert into products (subcategory_id, name, price, material, display_order)
select id, 'Ankle Foot Orthosis Dewasa', 1300000, 'Poly ethelyne', 1
from subcategories where slug = 'afo';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'AFO Anak-anak Statik & Dynamik (1 Psg) Kecil', 950000, 'Poly Propelene', 2
from subcategories where slug = 'afo';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'AFO Anak-anak Statik & Dynamik (1 Psg) Besar', 1200000, 'Poly Propelene', 3
from subcategories where slug = 'afo';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Sepatu Koreksi CTEV (Denis Brown)', 950000, 'Dural Alumunium + Shoes', 4
from subcategories where slug = 'afo';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'AFO Koreksi Stretching Splint', 950000, 'Poly ethelyne + Metal', 5
from subcategories where slug = 'afo';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Ankle Foot Orthosis CTEV Splint', 950000, 'Poly ethelyne', 6
from subcategories where slug = 'afo';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'PTB Brace Orthosis', 4000000, 'Dural Aluminium + PP/Fiber', 7
from subcategories where slug = 'afo';

-- LOWER EXTREMITY ORTHOSIS > FO
insert into products (subcategory_id, name, price, material, display_order)
select id, 'Orthopaedic Shoes Kecil', 650000, 'Leather', 1
from subcategories where slug = 'fo';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Orthopaedic Shoes Besar', 700000, 'Leather', 2
from subcategories where slug = 'fo';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Diabetic Shoes', 1500000, 'Plastazote/Spon/Leather', 3
from subcategories where slug = 'fo';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Medial Arch Support', 350000, 'Spon + polypropiline', 4
from subcategories where slug = 'fo';

-- LOWER EXTREMITY ORTHOSIS > KO
insert into products (subcategory_id, name, price, material, display_order)
select id, 'Knee Support', 150000, 'Elastis + Knee Joint', 1
from subcategories where slug = 'ko';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Knee Support with Knee Joint Brace', 600000, 'Elastis + Knee joint bar (import)', 2
from subcategories where slug = 'ko';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Knee Brace', 2200000, 'Dural Aluminium + PP', 3
from subcategories where slug = 'ko';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Foot Support (Arch Support, Calcaneus Support)', 300000, 'Spon + Polypropiline', 4
from subcategories where slug = 'ko';

-- ORTHOSIS SPINAL > TLSO
insert into products (subcategory_id, name, price, material, display_order)
select id, 'Knight Taylor Brace', 1500000, 'Dural Aluminium', 1
from subcategories where slug = 'tlso';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Jewet / Ekstension Brace', 1500000, 'Dural Aluminium + Plastik', 2
from subcategories where slug = 'tlso';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Boston Brace', 6500000, 'Poly Ethelyne', 3
from subcategories where slug = 'tlso';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'MSO (Munster Scoliosis Orthosis)', 6500000, 'Poly Propelene', 4
from subcategories where slug = 'tlso';

-- ORTHOSIS SPINAL > LSO
insert into products (subcategory_id, name, price, material, display_order)
select id, 'LS Elastis Corset (S)', 250000, 'Elastis + Bar support', 1
from subcategories where slug = 'lso';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'LS Elastis Corset (M)', 250000, 'Elastis + Bar support', 2
from subcategories where slug = 'lso';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'LS Elastis Corset (L)', 250000, 'Elastis + Bar support', 3
from subcategories where slug = 'lso';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'LS Elastis Corset (XL)', 250000, 'Elastis + Bar support', 4
from subcategories where slug = 'lso';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'LS Elastis Corset (XXL)', 250000, 'Elastis + Bar support', 5
from subcategories where slug = 'lso';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Lumbal Brace', 1500000, 'Poly Ethelyne', 6
from subcategories where slug = 'lso';

-- ORTHOSIS SPINAL > CO
insert into products (subcategory_id, name, price, material, display_order)
select id, 'Cervical Collar Soft', 250000, 'Spon', 1
from subcategories where slug = 'co';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Cervical Collar Semi Rigid', 350000, 'Spon + Mika', 2
from subcategories where slug = 'co';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Cervical Collar Rigid', 450000, 'Spon + Poly Propelene', 3
from subcategories where slug = 'co';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'SOMI Brace', 4000000, 'Metal', 4
from subcategories where slug = 'co';

-- PROSTHESIS > UPPER EXTREMITY PROSTHESIS
insert into products (subcategory_id, name, price, material, display_order)
select id, 'Transhumeral Prosthesis (Atas Siku)', 12000000, 'Glove Import', 1
from subcategories where slug = 'upper-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Elbow Disarticulation Prosthesis (Tepat Siku)', 10500000, 'Glove Import', 2
from subcategories where slug = 'upper-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Trans Radial Prosthesis (Bawah Siku)', 10500000, 'Glove Import', 3
from subcategories where slug = 'upper-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Wrist Disarticulation Prosthesis (Pergelangan Tangan)', 8500000, 'Glove Import', 4
from subcategories where slug = 'upper-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Finger Prosthesis (Jari Palsu)', 2000000, 'Glove Import', 5
from subcategories where slug = 'upper-extremity-prosthesis';

-- PROSTHESIS > LOWER EXTREMITY PROSTHESIS
-- Harga kosong di PDF asli ("....................") -> price = NULL
insert into products (subcategory_id, name, price, price_note, material, display_order)
select id, 'Hip Disarticulation Prothesis Endo Skeletal', null, 'Hubungi untuk info harga', 'Import', 1
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Hip Disarticulation Prothesis Ekso Skeletal', 9875000, 'Local', 2
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Transfemoral Prothesis Endo Skeletal (Kaki Palsu Atas Lutut) - Single Axis Cina', 34000000, 'Import', 3
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Transfemoral Prothesis Endo Skeletal (Kaki Palsu Atas Lutut) - Sach Foot Cina', 32000000, 'Import', 4
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Transfemoral Prothesis Endo Skeletal (Kaki Palsu Atas Lutut) - Single Axis Ottobock (Jerman)', 54000000, 'Import', 5
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Transfemoral Prothesis Endo Skeletal (Kaki Palsu Atas Lutut) - Sach Foot Ottobock (Jerman)', 48000000, 'Import', 6
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Transfemoral Prothesis Ekso Skeletal', 11000000, 'Local', 7
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Knee Disarticulation Prosthesis (Import)', 29500000, 'Import', 8
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Knee Disarticulation Prosthesis (Local)', 10000000, 'Local', 9
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Syme Prostesis', 5500000, 'Local', 10
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Transtibial Prothesis Endo Skeletal (Kaki Palsu Bawah Lutut) - Single Axis Cina', 14000000, 'Import', 11
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Transtibial Prothesis Endo Skeletal (Kaki Palsu Bawah Lutut) - Sach Foot Cina', 12500000, 'Import', 12
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Transtibial Prothesis Endo Skeletal (Kaki Palsu Bawah Lutut) - Single Axis Ottobock (Jerman)', 21000000, 'Import', 13
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Transtibial Prothesis Endo Skeletal (Kaki Palsu Bawah Lutut) - Sach Foot Ottobock (Jerman)', 18000000, 'Import', 14
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Transtibial Prothesis Ekso Skeletal (Kaki Palsu Bawah Lutut) - Lokal Telapak Cina', 7500000, 'Local', 15
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Transtibial Prothesis Ekso Skeletal (Kaki Palsu Bawah Lutut) - Lokal Telapak Ottobock (Jerman)', 8500000, 'Local', 16
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Ankle Disarticulation Prosthesis', 5000000, 'Local', 17
from subcategories where slug = 'lower-extremity-prosthesis';

insert into products (subcategory_id, name, price, material, display_order)
select id, 'Chopart / Lisfranc Prosthesis', 12500000, 'Import', 18
from subcategories where slug = 'lower-extremity-prosthesis';

-- MOBILITY AIDS > MOBILITY AIDS
-- Bahan kosong di PDF asli -> material = NULL
insert into products (subcategory_id, name, price, material, display_order)
select id, 'Walker CP', 6500000, null, 1
from subcategories where slug = 'mobility-aids';
