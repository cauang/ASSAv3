"""Estruturas padronizadas para reporte de erros e avisos com linha e coluna."""

from dataclasses import dataclass
from enum import Enum


class DiagnosticPhase(str, Enum):
    LEXICAL = "ERRO LÉXICO"
    SYNTAX = "ERRO SINTÁTICO"
    SEMANTIC = "ERRO SEMÂNTICO"
    WARNING = "AVISO SEMÂNTICO"


@dataclass(frozen=True)
class Diagnostic:
    phase: DiagnosticPhase
    message: str
    line: int
    column: int

    @property
    def is_error(self) -> bool:
        return self.phase != DiagnosticPhase.WARNING

    def format(self, source: str = "") -> str:
        header = f"[{self.phase.value}] Linha {self.line}, Coluna {self.column}: {self.message}"
        if not source or self.line < 1:
            return header

        lines = source.splitlines()
        if self.line > len(lines):
            return header

        code_line = lines[self.line - 1]
        caret_offset = max(0, self.column - 1)
        pointer = " " * caret_offset + "^"
        return f"{header}\n    {self.line:>4} | {code_line}\n         | {pointer}"
