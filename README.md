# Spring Waltz in TidalCycles

This project contains a TidalCycles arrangement inspired by the piece commonly shared online as "Spring Waltz" and also associated with "Mariage d'Amour".

## Files

- `SpringWaltz.tidal`: the arrangement
- `BootTidal.hs`: local Tidal boot script
- `start-tidal.sh`: helper command to start GHCi with the boot script

## What you need

You need:

- SuperCollider
- SuperDirt
- GHC / GHCi
- TidalCycles

This workspace already has GHCi and TidalCycles available.

## 1. Open SuperCollider

From a terminal:

```bash
scide
```

If `scide` is not available, try:

```bash
sclang
```

## 2. Start the SuperCollider audio server

Inside SuperCollider, evaluate:

```supercollider
s.boot;
```

Wait until the server is fully booted.

## 3. Start SuperDirt

Still inside SuperCollider, evaluate:

```supercollider
SuperDirt.start;
```

If SuperDirt is not installed yet, evaluate:

```supercollider
Quarks.install("SuperDirt");
thisProcess.recompile;
```

Then run again:

```supercollider
s.boot;
SuperDirt.start;
```

## 4. Open TidalCycles from this project

In a terminal:

```bash
cd /home/etherbeing/Documents/Projects/core/music
./start-tidal.sh
```

This loads the local boot file so `d1`, `d2`, `d3`, `hush`, and `setcps` are ready.

## 5. Load the song

Inside the GHCi prompt opened by `./start-tidal.sh`, run:

```haskell
:script SpringWaltz.tidal
```

The song starts immediately after the script is loaded.

## 6. Stop playback

Inside GHCi:

```haskell
hush
```

## 7. Reload after edits

After changing `SpringWaltz.tidal`, reload it with:

```haskell
:script SpringWaltz.tidal
```

## Troubleshooting

### No sound

Make sure both of these happened:

- `s.boot;`
- `SuperDirt.start;`

### Port or startup conflict

If Tidal says the external control port is already busy, another Tidal session may still be open. Close the older session or reuse it.

### `scide` not found

Try:

```bash
sclang
```

### Stop everything and restart cleanly

1. In GHCi, run `hush`
2. Close the Tidal terminal
3. In SuperCollider, stop and reboot the server if needed
4. Start again from step 2
