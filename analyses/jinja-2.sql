{%- set apples=["Gala","Red Delicious","Fuji","MacIntosh","Honeycrisp"] -%}

{% for i in apples %}
   
   {%-if i!="MacIntosh"-%}
    {{i}}
    {%-else-%}

        I hate {{i}}
    {%endif%}
{% endfor %}