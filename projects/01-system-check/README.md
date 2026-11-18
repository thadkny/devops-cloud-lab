# 01 – Első Bash rendszerellenőrző mini projekt

## Cél

Készíts egyszerű riportot a CPU-ról, memóriáról és a fájlrendszer szabad helyéről. Később bővítjük riasztási küszöbbel, JSON kimenettel, konténerrel és CI teszttel.

## Induló script

```bash
bash projects/01-system-check/system-check.sh
```

## Tanuló feladatok (szándékosan nem automatikusan megoldva)

1. Adj a kimenethez `uptime` értéket.
2. Írasd ki a `/` partíció telítettségét százalékban (`df`).
3. Ha 80% fölötti a kihasználtság, írjon `WARNING` üzenetet.
4. A script megfelelő `exit` kóddal térjen vissza.
5. Dokumentáld a parancsokat és készíts Git commitot.

## Biztonság

A script csak olvassa a rendszer állapotát. Ne használj `sudo`-t és ne írj felül rendszerfájlokat.
