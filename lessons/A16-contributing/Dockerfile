# The Docker image, plus what scripts/ci/check_compliance.py imports, plus
# Zephyr's main and v4.5-branch as they were on 24 December 2026.
FROM westwind
USER root
RUN cd /opt/zephyrproject/zephyr \
 && pip install --no-cache-dir python-dotenv jsonschema tree-sitter tree-sitter-cmake reuse natsort \
      gitlint-core unidiff yamllint sphinx-lint pylint ruff==0.14.2 clang-format vermin junitparser \
      python-magic gitpython pygithub tabulate \
 && git config --system --add safe.directory '*' \
 && for b in main:e92b5a32c093c3ea75a3ffc1cb16706c295dffda v4.5-branch:798f065e9f43d7eab7c440c7909297de5ca90930; do \
      git fetch --quiet --shallow-since=2026-10-20 https://github.com/zephyrproject-rtos/zephyr \
        "+${b#*:}:refs/remotes/origin/${b%%:*}" || exit 1; done
