**3.2版本已经过了维护生命周期，官方已经不再维护，请及时更新至5.0版本**
# ThinkPHP 3.2.5 KingbaseES 适配

本分支在原版 ThinkPHP 3.2.5 中增加 KingbaseES 内置驱动类，通过 PDO_KDB 支持 MySQL、Oracle 和 SQL Server 三种兼容模式。原有模型、查询、写入和事务接口保持不变。

## 使用方法

### 准备环境

安装匹配的金仓 PDO_KDB 扩展及客户端库，使用已启用该扩展的 PHP 5.6 和 Composer 2.2 LTS。

### Composer 安装独立适配包

在已有 ThinkPHP 3.2.5 项目根目录执行以下命令，安装金仓适配插件：

```bash
composer config repositories.thinkphp32-kingbase composer https://raw.githubusercontent.com/king-db/thinkphp-3.2-kingbase/3.2.5_kingbase/packaging/thinkphp32-kingbase
composer require kingbase/thinkphp32-kingbase
```

已安装的项目可执行 `composer update kingbase/thinkphp32-kingbase` 更新适配包。

插件安装后，原框架版本保持不变，不影响原有功能的使用。

在应用入口文件（通常为 `index.php`）中先加载 Composer 自动加载文件，再加载框架，保留入口文件的其他原有配置：

```php
require __DIR__ . '/vendor/autoload.php';
require __DIR__ . '/ThinkPHP/ThinkPHP.php';
```

项目已加载 `vendor/autoload.php` 时，无需重复加载。

### 连接配置

在 `Application/Common/Conf/config.php` 中设置 `DB_TYPE` 为 `kingbase`，填写数据库连接信息即可使用。可通过 `DB_KDB_MODE` 指定 `mysql`、`oracle` 或 `sqlserver`，省略时自动识别。

- [安装与连接配置](docs/KingbaseES安装与配置指南.md)
- [KingbaseES 访问示例](docs/KingbaseES访问示例.md)
- [测试工程配置与执行](test/README.md)

## 代码结构

- `ThinkPHP/Library/Think/Db/Driver/Kingbase.class.php`：KingbaseES 内置驱动类。
- `ThinkPHP/Library/Think/Db/Driver/Kingbase/`：三种模式的方言及共用处理类。
- `bin/`：连接诊断工具。
- `examples/`：连接配置示例。
- `test/`：功能测试工程。
- [`packaging/thinkphp32-kingbase/`](packaging/thinkphp32-kingbase/README.md)：独立适配包构建和发布。

## 构建适配包

构建需要 Bash、PHP CLI 和 `zip`。在仓库根目录执行，以下以 1.0.5 为例：

```bash
bash packaging/thinkphp32-kingbase/build.sh 1.0.5 /tmp/thinkphp32-kingbase-build
```

发布新版时，先在 [Composer 索引](packaging/thinkphp32-kingbase/packages.json)中添加版本和下载地址，再将新版本的 ZIP 构建到 `packaging/thinkphp32-kingbase/dist/`，与索引一起提交。旧包保留。

## 简介

ThinkPHP 是一个免费开源的，快速、简单的面向对象的 轻量级PHP开发框架 ，创立于2006年初，遵循Apache2开源协议发布，是为了敏捷WEB应用开发和简化企业应用开发而诞生的。ThinkPHP从诞生以来一直秉承简洁实用的设计原则，在保持出色的性能和至简的代码的同时，也注重易用性。并且拥有众多的原创功能和特性，在社区团队的积极参与下，在易用性、扩展性和性能方面不断优化和改进，已经成长为国内最领先和最具影响力的WEB应用开发框架，众多的典型案例确保可以稳定用于商业以及门户级的开发。

## 全面的WEB开发特性支持

最新的ThinkPHP为WEB应用开发提供了强有力的支持，这些支持包括：

*  MVC支持-基于多层模型（M）、视图（V）、控制器（C）的设计模式
*  ORM支持-提供了全功能和高性能的ORM支持，支持大部分数据库
*  模板引擎支持-内置了高性能的基于标签库和XML标签的编译型模板引擎
*  RESTFul支持-通过REST控制器扩展提供了RESTFul支持，为你打造全新的URL设计和访问体验
*  云平台支持-提供了对新浪SAE平台和百度BAE平台的强力支持，具备“横跨性”和“平滑性”，支持本地化开发和调试以及部署切换，让你轻松过渡，打造全新的开发体验。
*  CLI支持-支持基于命令行的应用开发
*  RPC支持-提供包括PHPRpc、HProse、jsonRPC和Yar在内远程调用解决方案
*  MongoDb支持-提供NoSQL的支持
*  缓存支持-提供了包括文件、数据库、Memcache、Xcache、Redis等多种类型的缓存支持

## 大道至简的开发理念

ThinkPHP从诞生以来一直秉承大道至简的开发理念，无论从底层实现还是应用开发，我们都倡导用最少的代码完成相同的功能，正是由于对简单的执着和代码的修炼，让我们长期保持出色的性能和极速的开发体验。在主流PHP开发框架的评测数据中表现卓越，简单和快速开发是我们不变的宗旨。

## 安全性

框架在系统层面提供了众多的安全特性，确保你的网站和产品安全无忧。这些特性包括：

*  XSS安全防护
*  表单自动验证
*  强制数据类型转换
*  输入数据过滤
*  表单令牌验证
*  防SQL注入
*  图像上传检测

## 商业友好的开源协议

ThinkPHP遵循Apache2开源协议发布。Apache Licence是著名的非盈利开源组织Apache采用的协议，该协议和BSD类似，鼓励代码共享和尊重原作者的著作权，同样允许代码修改，再作为开源或商业软件发布。
