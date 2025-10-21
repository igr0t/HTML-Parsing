# HTML Parsing by IGR0T



Este script Bash foi desenvolvido para **extrair URLs de páginas HTML e resolver seus endereços IP**, exibindo os resultados de forma organizada em tabela.

O projeto surgiu a partir dos conhecimentos adquiridos no curso da **DESEC**, que forneceu a base necessária para entender manipulação de arquivos, comandos de rede e parsing em Bash.

---

## Funcionalidades

- Faz o download do HTML de uma página web informada.
- Extrai todos os links (`href`) presentes na página.
- Resolve cada domínio para o endereço IP correspondente.
- Exibe os resultados em uma tabela organizada.
- Salva os resultados em um arquivo `.txt` com o nome do host.

---

## Como usar

1. Dê permissão de execução ao script:

```bash
chmod +x htmlparsing.sh
```
2. Execute o script passando a URL que deseja analisar:

./htmlparsing.sh https://example.com

<img width="427" height="347" alt="image" src="https://github.com/user-attachments/assets/1856945d-162d-4727-babf-0a86a716355d" />


