# StrongDesk

Cliente de acesso remoto da **StronGiga**. Liga-se ao servidor próprio da StronGiga e já traz tudo configurado: basta descarregar e executar.

## Versões

| Versão | Para quem | O que faz | Download |
|---|---|---|---|
| **StrongDesk** | Técnicos da StronGiga | Liga-se a outros computadores e recebe ligações | [Release `tecnico`](https://github.com/geral-strongiga-pt/strongdesk/releases/tag/tecnico) · [StrongDesk.exe](https://github.com/geral-strongiga-pt/strongdesk/releases/download/tecnico/StrongDesk.exe) |
| **StrongDesk QS** (em preparação) | Clientes | Só recebe ligações, sem instalar nem configurar | [Release `suporte`](https://github.com/geral-strongiga-pt/strongdesk/releases/tag/suporte) |

Plataformas: Windows (`.exe` e `.msi`), macOS (`.dmg`) e Android (`.apk`).

## Primeira execução

Os executáveis não têm assinatura de código.

- **Windows:** se aparecer o aviso do SmartScreen, carregar em **Mais informações → Executar mesmo assim**.
- **macOS:** botão direito na app → **Abrir**. Depois, dar as permissões de Gravação do ecrã e de Acessibilidade.
- **Android:** autorizar a instalação de apps de fontes desconhecidas.

## Compilar

As versões são compiladas no GitHub Actions: **Actions → Strongiga Build → Run workflow**.

| Branch | Versão | Release |
|---|---|---|
| `strongiga-tecnico` | StrongDesk | `tecnico` |
| `strongiga` | StrongDesk QS | `suporte` |

A configuração de cada versão (servidor, chave e opções bloqueadas) vai embutida e assinada em `res/strongiga-custom.txt`.

## Origem e licença

O StrongDesk é uma versão adaptada do [RustDesk](https://github.com/rustdesk/rustdesk), Copyright © Purslane Tech Pte. Ltd. É distribuído sob a licença [GNU AGPL-3.0](LICENCE), sem qualquer garantia. O código-fonte completo, com as alterações da StronGiga, está neste repositório.
