FROM my-site

COPY . /usr/share/nginx/html

EXPOSE 80

# Сборка образа
#       docker build -t site-app .
# # Bind Mount (8082)
#       docker run -d -p 8082:80 -v "C:\Users\Redmibook\Desktop\3 курс\образ\Mount\images:/usr/share/nginx/html/images" --name web site-app
# # Volume (8083)
#       docker volume create vol
#       docker run -d -p 8083:80 -v vol:/usr/share/nginx/html/images --name volume site-app
# # === Демонстрация ===
# # 1) Bind Mount — oshibka.png → Dashbord.png
#       Copy-Item images\Dashbord.png images\oshibka.png -Force
# # 2) Volume — Способ 1 (docker cp): yashik.png → glaza.png
#       docker cp images\glaza.png volume:/usr/share/nginx/html/images/yashik.png
# # 3) Volume — Способ 2 (docker exec): oshibka.png → Dashbord.png
#       docker exec volume sh -c "cd /usr/share/nginx/html/images && cp Dashbord.png oshibka.png"