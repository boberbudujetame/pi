#!/bin/bash 

DIRECTORY=${1-:} #ustawiamy sobie naszą zmienną 
if [[ ! -d "$DIRECTORY" ]]; then   #nasz warunek, czyli gdy podany katalog nie istnieje 
    echo "Podany katalog nie istnieje"   #wypisuje  komunikat
    exit 2   #kod wyjścia 
fi    # koniec warunku

date +"%F %T"   #wypisanie daty jeśli ten poprzedni warunek nie jest spełniony 

if  [[ -d "$DIRECTORY" ]]; then # warunek jeśli podany katalog istnieje 
    du -sh  "$DIRECTORY"/*  | sort -h | tail -5    # tu wypisujemy rozmiary plików z podkataloguów , potem te pliki sortujemy  i na końcu każemy mu wypisać 5 największych z nich 
fi
