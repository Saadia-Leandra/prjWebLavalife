document.addEventListener('DOMContentLoaded', function () {
    var txtAgeMin = document.getElementById('<%= txtAgeMin.ClientID %>');
    var txtAgeMax = document.getElementById('<%= txtAgeMax.ClientID %>');

    if (txtAgeMin && txtAgeMax) {
        txtAgeMin.addEventListener('change', function () {
            var min = parseInt(this.value);
            var max = parseInt(txtAgeMax.value);

            if (min && max && min > max) {
                alert('Âge minimum ne peut pas être supérieur à l\'âge maximum');
                this.value = '';
            }
        });

        txtAgeMax.addEventListener('change', function () {
            var max = parseInt(this.value);
            var min = parseInt(txtAgeMin.value);

            if (min && max && max < min) {
                alert('Âge maximum ne peut pas être inférieur à l\'âge minimum');
                this.value = '';
            }
        });
    }
});