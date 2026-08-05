import ballerina/http;

public type Country record {|
    string name;
    string continent;
    int population;
    decimal gdp;
    decimal area;
|};

public type CountryResponse record {|
    string name;
    string continent;
    decimal gdpPerCapita;
|};

Country[] countries = [
    {
        name: "United States",
        continent: "North America",
        population: 331000000,
        gdp: 27360000000000d,
        area: 9833517d
    },
    {
        name: "China",
        continent: "Asia",
        population: 1439323776,
        gdp: 17730000000000d,
        area: 9596961d
    },
    {
        name: "India",
        continent: "Asia",
        population: 1380004385,
        gdp: 3200000000000d,
        area: 3287263d
    },
    {
        name: "Germany",
        continent: "Europe",
        population: 83166711,
        gdp: 4500000000000d,
        area: 357022d
    },
    {
        name: "Brazil",
        continent: "South America",
        population: 212559417,
        gdp: 1944400000000d,
        area: 8515767d
    }
];

service / on new http:Listener(8080) {

    resource function get countries() returns CountryResponse[] {
        CountryResponse[] topCountries =
            from Country country in countries
            where country.population >= 100000000
                && country.area >= 1000000d
            let decimal gdpPerCapita =
                (country.gdp / country.population).round(2)
            order by gdpPerCapita descending
            limit 10
            select {
                name: country.name,
                continent: country.continent,
                gdpPerCapita: gdpPerCapita
            };

        return topCountries;
    }
}