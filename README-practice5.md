# Практическая работа №5. Факты о сервере

Распакуй файлы в папку предыдущего проекта Ansible (рядом с compose.yaml и inventory.ini).
При запущенном Docker Desktop выполни в терминале этой папки:

```bash
docker compose up -d web1 web2
docker compose run --rm controller bash practice5.sh
```

Сравни три значения `real` с фактами и без фактов. Сделай скриншоты вывода setup, замеров, содержимого pg-memory.conf и повторного запуска memory.yml (ожидается changed=0).

В шаблоне используется четверть доступной по фактам памяти для shared_buffers, результат целый с суффиксом MB. Конфигурация сохраняется в /home/ansible/pg-memory.conf как учебный файл, не применяется к PostgreSQL. Формула и путь выбраны самостоятельно, поскольку теория к заданию не предоставлена. Docker может показывать память общей Linux-среды, а не физически выделенную отдельному контейнеру.

Сохрани в существующий репозиторий:

```bash
git add facts.yml with-facts.yml without-facts.yml memory.yml templates/pg-memory.conf.j2 practice5.sh README-practice5.md
git commit -m "Practice 5: server facts"
git push
```
