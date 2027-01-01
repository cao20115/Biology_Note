#Tips

# Ad-notes

--- 

基本模板：
````text
```ad-<type> # Admonition。有关可用类型的列表，请参见下文。
title:                  # Admonition标题.
collapse:            # 创建可折叠的Admonition。
icon:                  # 覆盖图标。
color:                 # 覆盖颜色。

这是一段文本内容.......
```
````

---

标题：
````text
```ad-note
title: Title
Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla et euismod nulla.
```
````

效果如下

```ad-note
title: Title
Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla et euismod nulla.
```

---

折叠：
````text
```ad-note
title:
collapse: open
Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla et euismod nulla.
```
````

效果如下：

```ad-note
title: Title
collapse: close
Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla et euismod nulla.
```