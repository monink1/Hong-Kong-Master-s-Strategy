我的文件路径为E:\node\lifeway，在docker-compose.yml使用的是绝对路径，根据具体的

MYSQL_DATABASE: mysql-life   # 自动创建的数据库名（后端需连接这个库）
build: E:\node\lifeway\backend  # 你的后端代码实际路径（不要改）
build: E:\node\lifeway\frontend  # 你的前端代码实际路径（不要改）

进行修改

下载docker-desktop

https://www.docker.com/products/docker-desktop/

和MySQL Workbench 8.0 CE

https://dev.mysql.com/downloads/workbench/

docker-desktop更新以下内容：

{
  "experimental": false,
  "features": {
    "buildkit": true
  },
  "registry-mirrors": [
    "https://hub-mirror.c.163.com",
    "https://mirror.ccs.tencentyun.com"
  ]
}

```powershell
cd E:\node\lifeway\docker
docker-compose up -d --build

然后打开mysqlworkbench,新建连接： 密码是123456


然后点击file->open sql script->选择文件夹中的mysql_tables.sql，运行

而后右键tables下的apps->table data import wizard-> 选择文件夹中的app.csv，点next即可导入成功

其余也是同样的流程，分别给apps导入app.csv,things导入100things.csv，game_sales导入vgsales.csv

