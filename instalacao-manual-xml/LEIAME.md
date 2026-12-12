# Exportador XML do orçamento — instalação manual

O atualizador do GitHub (versão Manual) bloqueia de propósito tudo em `System/budget` e não aceita `.exe`, então **esta pasta não é uma release** e o atualizador não a baixa. Ela é aplicada à mão, na visita técnica.

## O que instala

Apenas os 4 arquivos do exportador XML, copiados do Promob Start que já exporta corretamente (chegaram nele pela versão 2026.10.05.1, em 04/11/2026):

| Arquivo | SHA256 |
|---|---|
| `System/budget/SendTo/sendTo.xml` | `8AF1076256D034FAA57C8175387514C02B93F45B54A2086965337C2A8CB318EF` |
| `System/budget/SendTo/ArquivoXMLListagem.xsl` | `A19F5DD7B0912E5D553C43EB9C886B8742C118B0652B105E40ED0AEDC763166B` |
| `System/budget/SendTo/ListagemCompatibilidadePlus.xsl` | `C2D8B30CC466392E209FA0D417EBCF0C420915CBFB5233F751851C5466256B2B` |
| `System/budget/Layouts/Listing/ListagemAgrupamento.xsl` | `9EC68D292479D660A83FA688C2DBB5963F93BD8BD2358B8221D42FC5CC4AF1DE` |

**Não** mexe em `padrao.rules`, preços, margens, layouts de impressão nem no atualizador.

## Como rodar na máquina da cliente

1. Salve o projeto e **feche o Promob Start** (e o Plus, se estiver aberto).
2. Baixe o repositório (GitHub → Code → Download ZIP) e extraia. Use a pasta `instalacao-manual-xml` inteira (o script e a subpasta `arquivos`).
3. Abra o PowerShell nessa pasta e rode:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\Instalar-ExportadorXML.ps1
   ```

   Se a pasta do Start exigir administrador, o script pede a elevação sozinho. Se o Start não estiver em `C:\Promob Start 2.0`, acrescente `-PastaStart "D:\caminho\Promob Start 2.0"`.
4. Abra o Start, gere o orçamento e use **Enviar para → Arquivo XML** (ou "Arquivo XML com materiais (completo)").

Outros modos:

- Só conferir, sem alterar nada: `-Verificar`
- Desfazer a última instalação: `-Desfazer` (recusa se algum dos 4 arquivos foi alterado depois; `-Forcar` restaura mesmo assim)
- Desfazer um backup específico: `-Desfazer -Backup "<Start>\BackupExportadorXML\<data-hora>"`

## Segurança

- Confere o SHA256 dos 4 arquivos do pacote antes de copiar; se algum foi alterado, para sem tocar no Start.
- Backup dos arquivos atuais em `<Start>\BackupExportadorXML\<data-hora>`, com `recibo.json` (hash antes/depois). Fica fora de `AtualizacoesBackup` para não se misturar com os backups do atualizador.
- Confere o SHA256 no destino depois de copiar; se algo falhar, reverte o que já foi escrito.
- Rodar de novo é seguro: se os arquivos já estiverem iguais, não faz nada.
