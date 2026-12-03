@echo off
REM Downloads the photos for the website into this images folder.
REM Just double-click this file. You need an internet connection.

cd /d "%~dp0"
echo Downloading photos from Wikimedia Commons...
echo.
curl -s -f -L -A "MamaNjeriKitchen-StudentProject/1.0" -o "hero.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e0/Nyama_choma_in_nairobi_kenya.jpg/1920px-Nyama_choma_in_nairobi_kenya.jpg" && echo   OK      hero.jpg || echo   FAILED  hero.jpg
curl -s -f -L -A "MamaNjeriKitchen-StudentProject/1.0" -o "about.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/4/4b/Brewing_Tea.jpg/1280px-Brewing_Tea.jpg" && echo   OK      about.jpg || echo   FAILED  about.jpg
curl -s -f -L -A "MamaNjeriKitchen-StudentProject/1.0" -o "offer.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/f/ff/Nyama_choma_barbeque.jpg/1280px-Nyama_choma_barbeque.jpg" && echo   OK      offer.jpg || echo   FAILED  offer.jpg
curl -s -f -L -A "MamaNjeriKitchen-StudentProject/1.0" -o "tilapia.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/8/85/Fried_Tilapia%%2C_Ugali%%2C_Sukuma_Wiki_and_Kachumbari_%%28From_Kisumu%%29.JPG/960px-Fried_Tilapia%%2C_Ugali%%2C_Sukuma_Wiki_and_Kachumbari_%%28From_Kisumu%%29.JPG" && echo   OK      tilapia.jpg || echo   FAILED  tilapia.jpg
curl -s -f -L -A "MamaNjeriKitchen-StudentProject/1.0" -o "pilau.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/2/2b/Pilau%%2C_Samosa%%2CFried_Mutton_and_Kachumbari_%%28Mombasa_Island%%29.JPG/960px-Pilau%%2C_Samosa%%2CFried_Mutton_and_Kachumbari_%%28Mombasa_Island%%29.JPG" && echo   OK      pilau.jpg || echo   FAILED  pilau.jpg
curl -s -f -L -A "MamaNjeriKitchen-StudentProject/1.0" -o "mandazi.jpg" "https://upload.wikimedia.org/wikipedia/commons/6/69/Bowl_of_mandazi.jpg" && echo   OK      mandazi.jpg || echo   FAILED  mandazi.jpg
curl -s -f -L -A "MamaNjeriKitchen-StudentProject/1.0" -o "chapati.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/f/fe/2_Chapati_warm_and_ready_to_be_eaten.jpg/960px-2_Chapati_warm_and_ready_to_be_eaten.jpg" && echo   OK      chapati.jpg || echo   FAILED  chapati.jpg
curl -s -f -L -A "MamaNjeriKitchen-StudentProject/1.0" -o "beef-fry.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a8/Fried_Steak%%2C_Ugali_and_Sukuma_Wiki_%%28Embu%%29.JPG/960px-Fried_Steak%%2C_Ugali_and_Sukuma_Wiki_%%28Embu%%29.JPG" && echo   OK      beef-fry.jpg || echo   FAILED  beef-fry.jpg
curl -s -f -L -A "MamaNjeriKitchen-StudentProject/1.0" -o "githeri.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c6/Githeri_Meal.jpg/960px-Githeri_Meal.jpg" && echo   OK      githeri.jpg || echo   FAILED  githeri.jpg
curl -s -f -L -A "MamaNjeriKitchen-StudentProject/1.0" -o "ugali-spinach.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/1/17/Kenyan_Ugali_with_spinach.jpg/960px-Kenyan_Ugali_with_spinach.jpg" && echo   OK      ugali-spinach.jpg || echo   FAILED  ugali-spinach.jpg
curl -s -f -L -A "MamaNjeriKitchen-StudentProject/1.0" -o "party-platter.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a3/Wedding_food_in_Nairobi.jpg/960px-Wedding_food_in_Nairobi.jpg" && echo   OK      party-platter.jpg || echo   FAILED  party-platter.jpg
echo.
echo Done! Refresh the website to see the photos.
pause
