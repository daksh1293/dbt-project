{%- set apples = ["fuji", "gala", "honeycrisp","honeygold","granny smith"] -%}

{% for i in apples %}   
    {% if i !="gala" %}
        {{ i }}
    {% else %}
        I hate {{ i }}
    {% endif %}
{% endfor %}
