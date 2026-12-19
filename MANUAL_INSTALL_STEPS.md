# Ручная установка зависимостей для macOS

Этот документ описывает необходимые ручные шаги для корректного построения проекта `open-webui-desktop` на macOS.

## Установите Xcode Command Line Tools

Убедитесь, что на вашем компьютере установлены Xcode Command Line Tools:

```bash
xcode-select --install
```

## Переменные окружения

Для сборки `sentencepiece` необходимо установить следующие переменные среды:

```bash
export MACOSX_DEPLOYMENT_TARGET=10.13
export SDKROOT=$(xcode-select -print-path)/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk
```

Эти переменные обеспечивают соответствие минимальной версии macOS требованиям библиотеки (C++17 features становятся доступны только начиная с macOS 10.13).

### Постоянное хранение переменных

Для автоматических переназначений переменных при открытии терминала добавьте следующую строку в файл `~/.zshrc` (или `~/.bash_profile`, в зависимости от используемой оболочки):

```bash
# Для сборки sentencepiece на macOS
export MACOSX_DEPLOYMENT_TARGET=10.13
export SDKROOT=$(xcode-select -print-path)/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk
```

После добавления обновите текущую сессию:

```bash
source ~/.zshrc
```

## Ручная установка `sentencepiece`

Если автоматическая сборка `sentencepiece` через `npm run dev` завершается ошибкой, установите предварительно скомпилированный пакет:

```bash
pip3 install sentencepiece==0.2.3 --prefer-binary
```

Флаг `--prefer-binary` гарантирует, что будет загружен готовый бинарный пакет, если он доступен.

## Дальнейшие действия

После выполнения ручных шагов запустите проект:

```bash
npm run dev
```

---

**Важно:** Эти шаги относятся к проекту `open-webui-desktop` и могут отличаться для других проектов.
