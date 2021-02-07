# preload.sh

To generate the static pages:

~~~bash
cd ${project_root}

# debug + draft
hugo server --bind=<ip> -b <ip> -D --debug
hugo -s . -d public/ -b "https://preload.sh" -D --debug

# relase
hugo -s . -d public/ -b "https://preload.sh"
~~~
