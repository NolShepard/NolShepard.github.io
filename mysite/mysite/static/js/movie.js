var data;

document.addEventListener("DOMContentLoaded", () => {
    const searchbar = document.getElementById('searchbar')
    searchbar.addEventListener('keyup', () => {search_movies(searchbar.value)})
    document.getElementById('movies_title').addEventListener('click', () => {sortMovies(0)})
    document.getElementById('movies_disc').addEventListener('click', () => {sortMovies(1)})
    document.getElementById('movies_type').addEventListener('click', () => {sortMovies(2)})
});

// Defining data function
function getdata() {

    // Storing data in form of JSON
    data = JSON.parse(document.getElementById('movies-data').textContent);
    console.log(data);
    hideloader();
    adddata(data);
}
// Calling that data function
getdata();

// Function to hide the loader
function hideloader() {
    document.getElementById("loading").style.display = "none";
}

// Add data rows
function adddata(data) {
    const table = document.getElementById("movies");

    // Loop to add all rows
    for (let r of data) {
        const row = document.createElement('tr');
        row.classList.add('data-row');
        const row_title = document.createElement('td');
        const row_movie_type = document.createElement('td');
        const row_movie_format = document.createElement('td');
        const row_movie_category = document.createElement('td');
        const row_production_company = document.createElement('td');

        row_title.textContent = r.title;
        row_movie_type.textContent = r.movie_type__movie_type;
        row_movie_format.textContent = r.movie_format__movie_format;
        row_movie_category.textContent = r.movie_category__movie_category ?? '';
        row_production_company.textContent = r.production_company__movie_producer ?? '';
        row.append(row_title, row_movie_type, row_movie_format, row_movie_category, row_production_company);

        table.append(row);
    }
}

// Function to hide rows
function show(data, search_input = "") {
    const table = document.getElementById("movies");
    const specificChildren = table.querySelectorAll('.data-row');

    // Loop and remove each one
    specificChildren.forEach(child => {
        if (search_input == "" || child.textContent.toLowerCase().includes(search_input)) {
            child.style.display = "table-row";
        }
        else {
            child.style.display = "none";
        }
    });
}

// JavaScript code
function search_movies(input) {
    input = input.toLowerCase();
    show(data, input);
}

function sortMovies(n) {
    switch (n) {
        case 0:
            data.sort(function (a, b) {
                var x = a.title.toLowerCase();
                var y = b.title.toLowerCase();
                return x.localeCompare(y);
            });
            show(data);
            break;
        case 1:
            data.sort(function (a, b) {
                var x = a.movie_type__movie_type.toLowerCase();
                var y = b.movie_type__movie_type.toLowerCase();
                return x.localeCompare(y);
            });
            show(data);
            break;
        case 2:
            data.sort(function (a, b) {
                var x = a.movie_format__movie_format.toLowerCase();
                var y = b.movie_format__movie_format.toLowerCase();
                return x.localeCompare(y);
            });
            show(data);
            break;
        // case 3:
        //     data.sort(function (a, b) {
        //         var x = a.movie_category__movie_category.toLowerCase();
        //         var y = b.movie_category__movie_category.toLowerCase();
        //         return x.localeCompare(y);
        //     });
        //     show(data);
        //     break;
        // case 4:
        //     data.sort(function (a, b) {
        //         var x = a.production_company__movie_producer.toLowerCase();
        //         var y = b.production_company__movie_producer.toLowerCase();
        //         return x.localeCompare(y);
        //     });
        //     show(data);
        //     break;
        default:
            break;
    }
}
