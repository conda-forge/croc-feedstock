@echo on
@setlocal EnableDelayedExpansion

go build -o=%LIBRARY_PREFIX%\bin\%PKG_NAME%.exe -ldflags="-s" || goto :error
go-licenses save . --save_path=license-files --ignore=filippo.io/nistec/internal/fiat || goto :error

goto :eof

:error
echo Failed with error #%errorlevel%.
exit 1
