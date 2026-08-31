#!/usr/bin/env python3
import pathlib
import re
import sys

spec = pathlib.Path(sys.argv[1])
spec.write_text(re.sub(r"(?m)^( *)anyOf:\n\1- \{\}\n\1- type: 'null'\n", r"\1{}\n",
                       spec.read_text()))
