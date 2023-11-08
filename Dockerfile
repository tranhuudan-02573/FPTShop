FROM openjdk:11-jdk-slim


# Cài đặt các công cụ cần thiết (git, Maven, OpenJDK, Tomcat)
RUN apt-get update \
    && apt-get install -y git maven tomcat9

# Tạo thư mục làm việc
WORKDIR /app

# Clone dự án từ Git (sử dụng PAT)
RUN git clone https://oauth2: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@github.com/tranhuudan-02573/Web_ThayLong2.git project_web

# Di chuyển vào thư mục dự án
WORKDIR /app/project_web

# Build ứng dụng Maven
RUN mvn clean package

# Đổi tên tệp JAR thành ROOT.war
RUN mv target/project_web.war /usr/local/tomcat/webapps/ROOT.war

# Khởi động Tomcat
CMD service tomcat9 start && tail -f /var/log/tomcat9/catalina.out

EXPOSE 8088

# Đặt định dạng mã hóa Unicode
ENV LANG = C.UTF-8
ENV LC_ALL C.UTF-8

