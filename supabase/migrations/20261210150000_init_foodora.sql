BEGIN;

CREATE TABLE IF NOT EXISTS public.zakaznici (
    id_zakaznika TEXT PRIMARY KEY,
    jmeno TEXT NOT NULL,
    prijmeni TEXT NOT NULL,
    email TEXT NOT NULL,
    telefon TEXT NOT NULL,
    mesto TEXT NOT NULL CHECK (mesto IN ('Cheb', 'Sokolov'))
);

CREATE TABLE IF NOT EXISTS public.nabidka_jidel (
    id_jidla TEXT PRIMARY KEY,
    nazev_jidla TEXT NOT NULL,
    restaurace TEXT NOT NULL,
    kategorie TEXT NOT NULL,
    cena INTEGER NOT NULL CHECK (cena >= 0)
);

CREATE TABLE IF NOT EXISTS public.objednavky (
    id_objednavky TEXT PRIMARY KEY,
    datum DATE NOT NULL,
    id_zakaznika TEXT NOT NULL REFERENCES public.zakaznici(id_zakaznika) ON UPDATE CASCADE ON DELETE RESTRICT,
    zakaznik_jmeno TEXT NOT NULL,
    adresa TEXT NOT NULL,
    stav TEXT NOT NULL CHECK (stav IN ('Připravuje se', 'Na cestě', 'Doručeno', 'Zrušeno')),
    doprava INTEGER NOT NULL DEFAULT 0 CHECK (doprava >= 0),
    celkem INTEGER NOT NULL DEFAULT 0 CHECK (celkem >= 0)
);

CREATE TABLE IF NOT EXISTS public.polozky_objednavek (
    id_polozky TEXT PRIMARY KEY,
    id_objednavky TEXT NOT NULL REFERENCES public.objednavky(id_objednavky) ON UPDATE CASCADE ON DELETE CASCADE,
    id_jidla TEXT NOT NULL REFERENCES public.nabidka_jidel(id_jidla) ON UPDATE CASCADE ON DELETE RESTRICT,
    jidlo TEXT NOT NULL,
    kategorie TEXT NOT NULL,
    restaurace TEXT NOT NULL,
    cena INTEGER NOT NULL CHECK (cena >= 0),
    ks INTEGER NOT NULL CHECK (ks > 0),
    celkem INTEGER NOT NULL CHECK (celkem >= 0)
);

CREATE TABLE IF NOT EXISTS public.uzivatele (
    id_uzivatele TEXT PRIMARY KEY,
    login TEXT NOT NULL UNIQUE,
    jmeno_a_prijmeni TEXT NOT NULL,
    oddeleni TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS public.role (
    id_role TEXT PRIMARY KEY,
    nazev_role TEXT NOT NULL UNIQUE,
    popis_opravneni TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS public.prirazeni_roli (
    id_prirazeni TEXT PRIMARY KEY,
    id_uzivatele TEXT NOT NULL REFERENCES public.uzivatele(id_uzivatele) ON UPDATE CASCADE ON DELETE CASCADE,
    login TEXT NOT NULL,
    jmeno TEXT NOT NULL,
    id_role TEXT NOT NULL REFERENCES public.role(id_role) ON UPDATE CASCADE ON DELETE CASCADE,
    nazev_role TEXT NOT NULL,
    UNIQUE (id_uzivatele, id_role)
);

INSERT INTO public.zakaznici VALUES ('ZAK-01', 'Petr', 'Novák', 'petr.novak82@email.cz', '603 125 859', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-02', 'Petr', 'Svoboda', 'petr.svoboda36@email.cz', '605 328 242', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-03', 'Petr', 'Novotný', 'petr.novotny95@email.cz', '603 792 858', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-04', 'Petr', 'Dvořák', 'petr.dvorak70@email.cz', '603 704 532', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-05', 'Petr', 'Černý', 'petr.cerny5@email.cz', '602 195 323', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-06', 'Petr', 'Procházka', 'petr.prochazka30@email.cz', '731 716 127', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-07', 'Petr', 'Kučera', 'petr.kucera72@email.cz', '605 833 765', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-08', 'Petr', 'Veselý', 'petr.vesely90@email.cz', '731 529 325', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-09', 'Petr', 'Horák', 'petr.horak58@email.cz', '737 384 928', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-10', 'Petr', 'Němec', 'petr.nemec1@email.cz', '777 925 263', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-11', 'Petr', 'Marek', 'petr.marek90@email.cz', '724 448 384', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-12', 'Petr', 'Pospíšil', 'petr.pospisil20@email.cz', '605 881 444', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-13', 'Petr', 'Pokorný', 'petr.pokorny14@email.cz', '603 489 199', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-14', 'Petr', 'Hájek', 'petr.hajek46@email.cz', '721 718 370', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-15', 'Petr', 'Král', 'petr.kral6@email.cz', '775 570 649', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-16', 'Petr', 'Jelínek', 'petr.jelinek16@email.cz', '724 180 665', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-17', 'Petr', 'Růžička', 'petr.ruzicka38@email.cz', '774 733 982', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-18', 'Petr', 'Beneš', 'petr.benes47@email.cz', '737 296 821', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-19', 'Petr', 'Fiala', 'petr.fiala9@email.cz', '602 777 333', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-20', 'Petr', 'Sedláček', 'petr.sedlacek99@email.cz', '608 181 975', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-21', 'Petr', 'Doležal', 'petr.dolezal30@email.cz', '603 489 384', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-22', 'Petr', 'Zeman', 'petr.zeman59@email.cz', '774 954 473', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-23', 'Petr', 'Kolář', 'petr.kolar21@email.cz', '721 463 314', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-24', 'Petr', 'Navrátil', 'petr.navratil86@email.cz', '608 818 799', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-25', 'Petr', 'Čermák', 'petr.cermak83@email.cz', '603 723 750', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-26', 'Petr', 'Vaněk', 'petr.vanek22@email.cz', '731 846 350', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-27', 'Petr', 'Urban', 'petr.urban21@email.cz', '728 488 376', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-28', 'Petr', 'Bláha', 'petr.blaha82@email.cz', '775 670 324', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-29', 'Petr', 'Kříž', 'petr.kriz88@email.cz', '721 963 886', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-30', 'Petr', 'Kovář', 'petr.kovar8@email.cz', '605 941 132', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-31', 'Petr', 'Kuba', 'petr.kuba41@email.cz', '724 374 167', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-32', 'Petr', 'Bartoš', 'petr.bartos28@email.cz', '737 997 835', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-33', 'Petr', 'Vlček', 'petr.vlcek41@email.cz', '605 771 611', 'Cheb') ON CONFLICT (id_zakaznika) DO NOTHING;
INSERT INTO public.zakaznici VALUES ('ZAK-34', 'Petr', 'Polák', 'petr.polak51@email.cz', '774 569 246', 'Sokolov') ON CONFLICT (id_zakaznika) DO NOTHING;

INSERT INTO public.nabidka_jidel VALUES ('JID-01', 'Cheeseburger + hranolky', 'Burger Cheb', 'Burgery', 229) ON CONFLICT (id_jidla) DO NOTHING;
INSERT INTO public.nabidka_jidel VALUES ('JID-02', 'Double Burger', 'Burger Cheb', 'Burgery', 249) ON CONFLICT (id_jidla) DO NOTHING;
INSERT INTO public.nabidka_jidel VALUES ('JID-03', 'Pizza Margherita', 'Pizzeria Cheb', 'Pizza', 185) ON CONFLICT (id_jidla) DO NOTHING;
INSERT INTO public.nabidka_jidel VALUES ('JID-04', 'Pizza Šunková', 'Pizzeria Cheb', 'Pizza', 199) ON CONFLICT (id_jidla) DO NOTHING;
INSERT INTO public.nabidka_jidel VALUES ('JID-05', 'Pizza Sýrová', 'Pizzeria Sokolov', 'Pizza', 215) ON CONFLICT (id_jidla) DO NOTHING;
INSERT INTO public.nabidka_jidel VALUES ('JID-06', 'Kebab v tortille', 'Kebab Sokolov', 'Kebab', 145) ON CONFLICT (id_jidla) DO NOTHING;
INSERT INTO public.nabidka_jidel VALUES ('JID-07', 'Kebab box s hranolky', 'Kebab Sokolov', 'Kebab', 155) ON CONFLICT (id_jidla) DO NOTHING;
INSERT INTO public.nabidka_jidel VALUES ('JID-08', 'Smažené nudle kuřecí', 'Asia Bistro Cheb', 'Asie', 160) ON CONFLICT (id_jidla) DO NOTHING;
INSERT INTO public.nabidka_jidel VALUES ('JID-09', 'Pho Bo', 'Asia Bistro Cheb', 'Asie', 175) ON CONFLICT (id_jidla) DO NOTHING;
INSERT INTO public.nabidka_jidel VALUES ('JID-10', 'Smažený sýr + hranolky', 'Hospoda Sokolov', 'Česká', 179) ON CONFLICT (id_jidla) DO NOTHING;
INSERT INTO public.nabidka_jidel VALUES ('JID-11', 'Svíčková na smetaně', 'Hospoda Sokolov', 'Česká', 195) ON CONFLICT (id_jidla) DO NOTHING;
INSERT INTO public.nabidka_jidel VALUES ('JID-12', 'Coca-Cola 0,5l', 'Burger Cheb', 'Nápoje', 45) ON CONFLICT (id_jidla) DO NOTHING;

INSERT INTO public.objednavky VALUES ('OBJ-01', DATE '2026-11-02', 'ZAK-01', 'Petr Novák', 'Dukelská 54, Cheb', 'Doručeno', 39, 537) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-02', DATE '2026-11-03', 'ZAK-02', 'Petr Svoboda', 'Sportsmenů 10, Sokolov', 'Doručeno', 39, 224) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-03', DATE '2026-11-04', 'ZAK-03', 'Petr Novotný', 'Školní 49, Cheb', 'Doručeno', 39, 328) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-04', DATE '2026-11-05', 'ZAK-04', 'Petr Dvořák', 'Krušnohorská 35, Sokolov', 'Doručeno', 0, 430) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-05', DATE '2026-11-06', 'ZAK-05', 'Petr Černý', 'Svobody 39, Cheb', 'Doručeno', 39, 329) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-06', DATE '2026-11-07', 'ZAK-06', 'Petr Procházka', 'Jednoty 32, Sokolov', 'Doručeno', 39, 439) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-07', DATE '2026-11-08', 'ZAK-07', 'Petr Kučera', 'Svobody 8, Cheb', 'Doručeno', 39, 359) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-08', DATE '2026-11-09', 'ZAK-08', 'Petr Veselý', 'Jednoty 57, Sokolov', 'Doručeno', 0, 175) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-09', DATE '2026-11-10', 'ZAK-09', 'Petr Horák', 'Dukelská 16, Cheb', 'Doručeno', 39, 308) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-10', DATE '2026-11-11', 'ZAK-10', 'Petr Němec', 'Závodu míru 16, Sokolov', 'Doručeno', 39, 429) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-11', DATE '2026-11-12', 'ZAK-11', 'Petr Marek', 'Evropská 6, Cheb', 'Doručeno', 39, 84) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-12', DATE '2026-11-13', 'ZAK-12', 'Petr Pospíšil', 'Sokolovská 53, Sokolov', 'Doručeno', 0, 319) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-13', DATE '2026-11-14', 'ZAK-13', 'Petr Pokorný', 'Evropská 49, Cheb', 'Doručeno', 39, 288) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-14', DATE '2026-11-15', 'ZAK-14', 'Petr Hájek', 'Krušnohorská 9, Sokolov', 'Doručeno', 39, 224) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-15', DATE '2026-11-16', 'ZAK-15', 'Petr Král', 'Komenského 36, Cheb', 'Doručeno', 39, 328) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-16', DATE '2026-11-17', 'ZAK-16', 'Petr Jelínek', 'Krušnohorská 17, Sokolov', 'Doručeno', 0, 430) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-17', DATE '2026-11-18', 'ZAK-17', 'Petr Růžička', 'Wolkerova 14, Cheb', 'Doručeno', 39, 184) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-18', DATE '2026-11-19', 'ZAK-18', 'Petr Beneš', 'Sportsmenů 46, Sokolov', 'Doručeno', 39, 439) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-19', DATE '2026-11-20', 'ZAK-19', 'Petr Fiala', 'Dukelská 26, Cheb', 'Doručeno', 39, 359) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-20', DATE '2026-11-21', 'ZAK-20', 'Petr Sedláček', 'Jednoty 29, Sokolov', 'Doručeno', 0, 350) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-21', DATE '2026-11-22', 'ZAK-21', 'Petr Doležal', 'Komenského 8, Cheb', 'Doručeno', 39, 487) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-22', DATE '2026-11-23', 'ZAK-22', 'Petr Zeman', 'Sportsmenů 15, Sokolov', 'Doručeno', 39, 234) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-23', DATE '2026-11-24', 'ZAK-23', 'Petr Kolář', 'Evropská 22, Cheb', 'Doručeno', 39, 84) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-24', DATE '2026-11-25', 'ZAK-24', 'Petr Navrátil', 'Závodu míru 38, Sokolov', 'Doručeno', 0, 548) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-25', DATE '2026-11-26', 'ZAK-25', 'Petr Čermák', 'Žižkova 38, Cheb', 'Doručeno', 39, 537) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-26', DATE '2026-11-27', 'ZAK-26', 'Petr Vaněk', 'Sportsmenů 1, Sokolov', 'Doručeno', 39, 224) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-27', DATE '2026-11-28', 'ZAK-27', 'Petr Urban', 'Evropská 46, Cheb', 'Doručeno', 39, 527) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-28', DATE '2026-11-01', 'ZAK-28', 'Petr Bláha', 'Závodu míru 15, Sokolov', 'Doručeno', 0, 430) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-29', DATE '2026-11-02', 'ZAK-29', 'Petr Kříž', 'Evropská 58, Cheb', 'Doručeno', 39, 184) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-30', DATE '2026-11-03', 'ZAK-30', 'Petr Kovář', 'Závodu míru 56, Sokolov', 'Na cestě', 39, 439) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-31', DATE '2026-11-04', 'ZAK-31', 'Petr Kuba', 'Školní 5, Cheb', 'Na cestě', 39, 199) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-32', DATE '2026-11-05', 'ZAK-32', 'Petr Bartoš', 'Sportsmenů 18, Sokolov', 'Na cestě', 0, 350) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-33', DATE '2026-11-06', 'ZAK-33', 'Petr Vlček', 'Komenského 14, Cheb', 'Připravuje se', 39, 308) ON CONFLICT (id_objednavky) DO NOTHING;
INSERT INTO public.objednavky VALUES ('OBJ-34', DATE '2026-11-07', 'ZAK-34', 'Petr Polák', 'Krušnohorská 47, Sokolov', 'Připravuje se', 39, 234) ON CONFLICT (id_objednavky) DO NOTHING;

INSERT INTO public.polozky_objednavek VALUES ('POL-01', 'OBJ-01', 'JID-02', 'Double Burger', 'Burgery', 'Burger Cheb', 249, 2, 498) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-02', 'OBJ-02', 'JID-03', 'Pizza Margherita', 'Pizza', 'Pizzeria Cheb', 185, 1, 185) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-03', 'OBJ-03', 'JID-04', 'Pizza Šunková', 'Pizza', 'Pizzeria Cheb', 199, 1, 199) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-04', 'OBJ-03', 'JID-12', 'Coca-Cola 0,5l', 'Nápoje', 'Burger Cheb', 45, 2, 90) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-05', 'OBJ-04', 'JID-05', 'Pizza Sýrová', 'Pizza', 'Pizzeria Sokolov', 215, 2, 430) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-06', 'OBJ-05', 'JID-06', 'Kebab v tortille', 'Kebab', 'Kebab Sokolov', 145, 2, 290) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-07', 'OBJ-06', 'JID-07', 'Kebab box s hranolky', 'Kebab', 'Kebab Sokolov', 155, 2, 310) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-08', 'OBJ-06', 'JID-12', 'Coca-Cola 0,5l', 'Nápoje', 'Burger Cheb', 45, 2, 90) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-09', 'OBJ-07', 'JID-08', 'Smažené nudle kuřecí', 'Asie', 'Asia Bistro Cheb', 160, 2, 320) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-10', 'OBJ-08', 'JID-09', 'Pho Bo', 'Asie', 'Asia Bistro Cheb', 175, 1, 175) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-11', 'OBJ-09', 'JID-10', 'Smažený sýr + hranolky', 'Česká', 'Hospoda Sokolov', 179, 1, 179) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-12', 'OBJ-09', 'JID-12', 'Coca-Cola 0,5l', 'Nápoje', 'Burger Cheb', 45, 2, 90) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-13', 'OBJ-10', 'JID-11', 'Svíčková na smetaně', 'Česká', 'Hospoda Sokolov', 195, 2, 390) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-14', 'OBJ-11', 'JID-12', 'Coca-Cola 0,5l', 'Nápoje', 'Burger Cheb', 45, 1, 45) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-15', 'OBJ-12', 'JID-01', 'Cheeseburger + hranolky', 'Burgery', 'Burger Cheb', 229, 1, 229) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-16', 'OBJ-12', 'JID-12', 'Coca-Cola 0,5l', 'Nápoje', 'Burger Cheb', 45, 2, 90) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-17', 'OBJ-13', 'JID-02', 'Double Burger', 'Burgery', 'Burger Cheb', 249, 1, 249) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-18', 'OBJ-14', 'JID-03', 'Pizza Margherita', 'Pizza', 'Pizzeria Cheb', 185, 1, 185) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-19', 'OBJ-15', 'JID-04', 'Pizza Šunková', 'Pizza', 'Pizzeria Cheb', 199, 1, 199) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-20', 'OBJ-15', 'JID-12', 'Coca-Cola 0,5l', 'Nápoje', 'Burger Cheb', 45, 2, 90) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-21', 'OBJ-16', 'JID-05', 'Pizza Sýrová', 'Pizza', 'Pizzeria Sokolov', 215, 2, 430) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-22', 'OBJ-17', 'JID-06', 'Kebab v tortille', 'Kebab', 'Kebab Sokolov', 145, 1, 145) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-23', 'OBJ-18', 'JID-07', 'Kebab box s hranolky', 'Kebab', 'Kebab Sokolov', 155, 2, 310) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-24', 'OBJ-18', 'JID-12', 'Coca-Cola 0,5l', 'Nápoje', 'Burger Cheb', 45, 2, 90) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-25', 'OBJ-19', 'JID-08', 'Smažené nudle kuřecí', 'Asie', 'Asia Bistro Cheb', 160, 2, 320) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-26', 'OBJ-20', 'JID-09', 'Pho Bo', 'Asie', 'Asia Bistro Cheb', 175, 2, 350) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-27', 'OBJ-21', 'JID-10', 'Smažený sýr + hranolky', 'Česká', 'Hospoda Sokolov', 179, 2, 358) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-28', 'OBJ-21', 'JID-12', 'Coca-Cola 0,5l', 'Nápoje', 'Burger Cheb', 45, 2, 90) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-29', 'OBJ-22', 'JID-11', 'Svíčková na smetaně', 'Česká', 'Hospoda Sokolov', 195, 1, 195) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-30', 'OBJ-23', 'JID-12', 'Coca-Cola 0,5l', 'Nápoje', 'Burger Cheb', 45, 1, 45) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-31', 'OBJ-24', 'JID-01', 'Cheeseburger + hranolky', 'Burgery', 'Burger Cheb', 229, 2, 458) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-32', 'OBJ-24', 'JID-12', 'Coca-Cola 0,5l', 'Nápoje', 'Burger Cheb', 45, 2, 90) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-33', 'OBJ-25', 'JID-02', 'Double Burger', 'Burgery', 'Burger Cheb', 249, 2, 498) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-34', 'OBJ-26', 'JID-03', 'Pizza Margherita', 'Pizza', 'Pizzeria Cheb', 185, 1, 185) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-35', 'OBJ-27', 'JID-04', 'Pizza Šunková', 'Pizza', 'Pizzeria Cheb', 199, 2, 398) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-36', 'OBJ-27', 'JID-12', 'Coca-Cola 0,5l', 'Nápoje', 'Burger Cheb', 45, 2, 90) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-37', 'OBJ-28', 'JID-05', 'Pizza Sýrová', 'Pizza', 'Pizzeria Sokolov', 215, 2, 430) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-38', 'OBJ-29', 'JID-06', 'Kebab v tortille', 'Kebab', 'Kebab Sokolov', 145, 1, 145) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-39', 'OBJ-30', 'JID-07', 'Kebab box s hranolky', 'Kebab', 'Kebab Sokolov', 155, 2, 310) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-40', 'OBJ-30', 'JID-12', 'Coca-Cola 0,5l', 'Nápoje', 'Burger Cheb', 45, 2, 90) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-41', 'OBJ-31', 'JID-08', 'Smažené nudle kuřecí', 'Asie', 'Asia Bistro Cheb', 160, 1, 160) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-42', 'OBJ-32', 'JID-09', 'Pho Bo', 'Asie', 'Asia Bistro Cheb', 175, 2, 350) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-43', 'OBJ-33', 'JID-10', 'Smažený sýr + hranolky', 'Česká', 'Hospoda Sokolov', 179, 1, 179) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-44', 'OBJ-33', 'JID-12', 'Coca-Cola 0,5l', 'Nápoje', 'Burger Cheb', 45, 2, 90) ON CONFLICT (id_polozky) DO NOTHING;
INSERT INTO public.polozky_objednavek VALUES ('POL-45', 'OBJ-34', 'JID-11', 'Svíčková na smetaně', 'Česká', 'Hospoda Sokolov', 195, 1, 195) ON CONFLICT (id_polozky) DO NOTHING;

INSERT INTO public.uzivatele VALUES ('UZI-01', 'petr.kral', 'Petr Král', 'IT') ON CONFLICT (id_uzivatele) DO NOTHING;
INSERT INTO public.uzivatele VALUES ('UZI-02', 'petr.bures', 'Petr Bureš', 'Dispečink') ON CONFLICT (id_uzivatele) DO NOTHING;
INSERT INTO public.uzivatele VALUES ('UZI-03', 'petr.mach', 'Petr Mach', 'Dispečink') ON CONFLICT (id_uzivatele) DO NOTHING;
INSERT INTO public.uzivatele VALUES ('UZI-04', 'petr.toman', 'Petr Toman', 'Restaurace') ON CONFLICT (id_uzivatele) DO NOTHING;
INSERT INTO public.uzivatele VALUES ('UZI-05', 'petr.havel', 'Petr Havel', 'Restaurace') ON CONFLICT (id_uzivatele) DO NOTHING;
INSERT INTO public.uzivatele VALUES ('UZI-06', 'petr.klima', 'Petr Klíma', 'Účetní') ON CONFLICT (id_uzivatele) DO NOTHING;
INSERT INTO public.uzivatele VALUES ('UZI-07', 'petr.soukup', 'Petr Soukup', 'Podpora') ON CONFLICT (id_uzivatele) DO NOTHING;
INSERT INTO public.uzivatele VALUES ('UZI-08', 'petr.valenta', 'Petr Valenta', 'Podpora') ON CONFLICT (id_uzivatele) DO NOTHING;
INSERT INTO public.uzivatele VALUES ('UZI-09', 'petr.moravec', 'Petr Moravec', 'Vedení') ON CONFLICT (id_uzivatele) DO NOTHING;
INSERT INTO public.uzivatele VALUES ('UZI-10', 'petr.krejci', 'Petr Krejčí', 'Audit') ON CONFLICT (id_uzivatele) DO NOTHING;

INSERT INTO public.role VALUES ('ROL-01', 'Admin', 'Plný přístup ke všem tabulkám a správě uživatelů.') ON CONFLICT (id_role) DO NOTHING;
INSERT INTO public.role VALUES ('ROL-02', 'Dispečer', 'Úprava stavu objednávek a sledování rozvozu.') ON CONFLICT (id_role) DO NOTHING;
INSERT INTO public.role VALUES ('ROL-03', 'Editor menu', 'Přidávání jídel a úprava cen v nabídce.') ON CONFLICT (id_role) DO NOTHING;
INSERT INTO public.role VALUES ('ROL-04', 'Účetní', 'Pouze čtení objednávek a kontrola tržeb.') ON CONFLICT (id_role) DO NOTHING;
INSERT INTO public.role VALUES ('ROL-05', 'Čtenář', 'Pouze prohlížení dat bez možnosti úprav.') ON CONFLICT (id_role) DO NOTHING;

INSERT INTO public.prirazeni_roli VALUES ('PRIR-01', 'UZI-01', 'petr.kral', 'Petr Král', 'ROL-01', 'Admin') ON CONFLICT (id_prirazeni) DO NOTHING;
INSERT INTO public.prirazeni_roli VALUES ('PRIR-02', 'UZI-02', 'petr.bures', 'Petr Bureš', 'ROL-02', 'Dispečer') ON CONFLICT (id_prirazeni) DO NOTHING;
INSERT INTO public.prirazeni_roli VALUES ('PRIR-03', 'UZI-02', 'petr.bures', 'Petr Bureš', 'ROL-05', 'Čtenář') ON CONFLICT (id_prirazeni) DO NOTHING;
INSERT INTO public.prirazeni_roli VALUES ('PRIR-04', 'UZI-03', 'petr.mach', 'Petr Mach', 'ROL-02', 'Dispečer') ON CONFLICT (id_prirazeni) DO NOTHING;
INSERT INTO public.prirazeni_roli VALUES ('PRIR-05', 'UZI-04', 'petr.toman', 'Petr Toman', 'ROL-03', 'Editor menu') ON CONFLICT (id_prirazeni) DO NOTHING;
INSERT INTO public.prirazeni_roli VALUES ('PRIR-06', 'UZI-04', 'petr.toman', 'Petr Toman', 'ROL-04', 'Účetní') ON CONFLICT (id_prirazeni) DO NOTHING;
INSERT INTO public.prirazeni_roli VALUES ('PRIR-07', 'UZI-05', 'petr.havel', 'Petr Havel', 'ROL-03', 'Editor menu') ON CONFLICT (id_prirazeni) DO NOTHING;
INSERT INTO public.prirazeni_roli VALUES ('PRIR-08', 'UZI-06', 'petr.klima', 'Petr Klíma', 'ROL-04', 'Účetní') ON CONFLICT (id_prirazeni) DO NOTHING;
INSERT INTO public.prirazeni_roli VALUES ('PRIR-09', 'UZI-07', 'petr.soukup', 'Petr Soukup', 'ROL-02', 'Dispečer') ON CONFLICT (id_prirazeni) DO NOTHING;
INSERT INTO public.prirazeni_roli VALUES ('PRIR-10', 'UZI-08', 'petr.valenta', 'Petr Valenta', 'ROL-05', 'Čtenář') ON CONFLICT (id_prirazeni) DO NOTHING;
INSERT INTO public.prirazeni_roli VALUES ('PRIR-11', 'UZI-09', 'petr.moravec', 'Petr Moravec', 'ROL-04', 'Účetní') ON CONFLICT (id_prirazeni) DO NOTHING;
INSERT INTO public.prirazeni_roli VALUES ('PRIR-12', 'UZI-10', 'petr.krejci', 'Petr Krejčí', 'ROL-05', 'Čtenář') ON CONFLICT (id_prirazeni) DO NOTHING;

CREATE OR REPLACE VIEW public.vw_dashboard_kategorie AS
SELECT kategorie, SUM(ks) AS celkem_ks, SUM(celkem) AS celkem_trzby
FROM public.polozky_objednavek GROUP BY kategorie ORDER BY celkem_trzby DESC;

CREATE OR REPLACE VIEW public.vw_dashboard_restaurace AS
SELECT restaurace, SUM(ks) AS celkem_ks, SUM(celkem) AS celkem_trzby
FROM public.polozky_objednavek GROUP BY restaurace ORDER BY celkem_trzby DESC;

CREATE OR REPLACE VIEW public.vw_dashboard_stavy AS
SELECT stav, COUNT(*) AS pocet_objednavek, SUM(celkem) AS celkem_kc
FROM public.objednavky GROUP BY stav ORDER BY pocet_objednavek DESC;

COMMIT;
