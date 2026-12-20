cd .. ..
pyside2-lupdate examples/ -ts examples/languages/en_US.ts
pyside2-lupdate examples/ -ts examples/languages/zh_CN.ts

lrelease examples/languages/en_US.ts
lrelease examples/languages/zh_CN.ts
