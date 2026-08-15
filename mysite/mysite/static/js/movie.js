var data;
// Defining async function
function getdata() {

    // Storing data in form of JSON
    data = JSON.parse(document.getElementById('movies-data').textContent);
    console.log(data);
    hideloader();
    show(data);
}
// Calling that async function
getdata();

// Function to hide the loader
function hideloader() {
    document.getElementById("loading").style.display = "none";
}
// Function to define innerHTML for HTML table
function show(data, search_input = "") {
    let tab = `<thead>
        <td onclick="sortMovies(0)">Title</td>
        <td onclick="sortMovies(1)">Disc</td>
        <td onclick="sortMovies(2)">Type</td>
        <td onclick="sortMovies(3)">Category</td>
        <td onclick="sortMovies(4)">Producer</td>
        </thead>`;
    // Loop to access all rows
    for (let r of data) {
        if (search_input == "") {
            tab += `<tr>
    <td>${r.title} </td>
    <td>${r.movie_type__movie_type}</td>
	<td>${r.movie_format__movie_format}</td>
	<td>${r.movie_category__movie_category}</td>		
    <td>${r.production_company__movie_producer}</td>	
</tr>`;
        } else if (r.title.toLowerCase().includes(search_input)) {
            tab += `<tr>
	<td>${r.title} </td>
	<td>${r.movie_type__movie_type}</td>
	<td>${r.movie_format__movie_format}</td>
	<td>${r.movie_category__movie_category}</td>		
    <td>${r.production_company__movie_producer}</td>	
</tr>`;
        }
    }
    // Setting innerHTML as tab variable
    document.getElementById("movies").innerHTML = tab;
}

// JavaScript code
function search_movies() {
    let input = document.getElementById("searchbar").value;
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
