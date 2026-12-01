PROJETO DEVOPS - PODMAN

Arquivos:
- index.html: página do site (versão 2.0)
- Containerfile: instruções para criar a imagem com Nginx

COMANDOS (execute dentro desta pasta):

1) Criar a imagem:
podman build -t meu-site-v2 .

2) Verificar as imagens:
podman images

3) Tentar criar o container com o nome solicitado na atividade:
podman run -d --name site-aluno -p 8888:80 meu-site-v2

Se aparecer erro de nome já utilizado, isso demonstra o conflito pedido na Etapa 3.
Se não aparecer erro porque não existe container antigo, continue normalmente e explique ao professor que não havia conflito no ambiente.

4) Verificar containers:
podman ps -a

5) Remover o container antigo (se existir):
podman rm -f site-aluno

6) Criar o container final em outra porta:
podman run -d --name site-aluno -p 9999:80 meu-site-v2

7) Verificar:
podman ps

8) Abrir no navegador:
http://localhost:9999

OBSERVAÇÃO:
O primeiro comando podman run pode iniciar o container normalmente se não houver
um container antigo chamado site-aluno. Para reproduzir o conflito, não crie
outro container com esse nome antes. A atividade depende de já existir um
container antigo com esse nome.
