# simple homebrew elf for the HBL

this is a homebrew app that prints "hello chat" to the screen. this does not require CFW (this is very old, if u have tiramisu or still using the browser exploit u can use this but most of u guys (or even all of you) are probably on aroma) to compile u would need dynamic_libs copied to /opt/devkitpro/legacywiiu (due to my custom library) and then compile

## run

to run this, you would have to put homebrew.elf in a subdir in sd:/wiiu/apps e.g. sd:/wiiu/apps/simpleapp with icon.png and meta.xml, then just launch through the HBL

## extract

in the releases page, simply extract the archive with 

```bash
tar -xjf elf.tbz2
```

### package

if you dont want to extract it, you can simply install through npm with

```bash
npm install @qroissant_elf/homebrewelf
```

then find it in node_modules/@qroissant_elf/homebrewelf/archive/elf.tbz2


### optional: install via github pkgs

requires authentication with a github token that has the `read:packages` scope

```bash
npm pack @qroissant3-elf/homebrewelf --registry=https://npm.pkg.github.com
tar -xzf qroissant3-elf-homebrewelf-*.tgz
tar -xjf package/archive/elf.tbz2
```

### dotnet

you can install package through dotnet

```bash
dotnet add package homebrewelf --version 1.0.0
```
