{% extends 'full.tpl' %}

{% block header %}
  h1My Custom Notebookh1
{% endblock %}

{% block input %}
  div class=input_area
    div class=prompt input_prompt
      span class=nIn [  ]span
    div
    div class=input
      {{ cell.source  highlight_code(strip_verbatim=True) }}
    div
  div
{% endblock %}

{% block output %}
  div class=output_wrapper
    div class=output
      {{ output.data['textplain']  ansi2html }}
    div
  div
{% endblock %}
