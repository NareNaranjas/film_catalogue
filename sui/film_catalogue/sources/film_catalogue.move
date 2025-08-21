module film_catalogue::film_catalogue {
    use sui::vec_map::{Self, VecMap};
    use std::string::{String};

    // * Estructuras
    public struct Film_catalogue has key, store {
        id: UID,
        films: VecMap<u64, Film>,
    }

    public struct Film has copy, drop, store {
        titulo: String,
        director: String,
        publicado: u16,
        categoria: String,
        protagonista: String,
        calificacion: u8,

    }

    // * Códigos de error
    const ID_YA_EXISTE: u64 = 10;
    const ID_NO_EXISTE: u64 = 11;

    // * Funciones
    #[allow(lint(self_transfer))]
    public fun create_catalogue(ctx: &mut TxContext) {
        let catalogo = vec_map::empty();

        let film_catalogue = Film_catalogue {
            id: object::new(ctx),
            films : catalogo,
        };

        transfer::transfer(film_catalogue, tx_context::sender(ctx));
    }

    public fun add_film(film_catalogue: &mut Film_catalogue, identificador: u64, titulo: String, director: String, publicado: u16, categoria: String, protagonista: String, calificacion: u8) {
        let film = Film { titulo, director, publicado, categoria, protagonista, calificacion};

        assert!(!film_catalogue.films.contains(&identificador), ID_YA_EXISTE);

        film_catalogue.films.insert(identificador, film)
    }

    
    public fun update_tittle(film_catalogue: &mut Film_catalogue, identificador: u64, titulo: String) {
        assert!(film_catalogue.films.contains(&identificador), ID_NO_EXISTE);

        let current_title = &mut film_catalogue.films.get_mut(&identificador).titulo;
        *current_title = titulo;
    }

    
    public fun update_director(film_catalogue: &mut Film_catalogue, identificador: u64, director: String) {
        assert!(film_catalogue.films.contains(&identificador), ID_NO_EXISTE);

        let current_director = &mut film_catalogue.films.get_mut(&identificador).director;
        *current_director = director;
    }


    public fun update_published(film_catalogue: &mut Film_catalogue, identificador: u64, publicado: u16) {
        assert!(film_catalogue.films.contains(&identificador), ID_NO_EXISTE);

        let current_published = &mut film_catalogue.films.get_mut(&identificador).publicado;
        *current_published = publicado;
    }

    public fun update_categoria(film_catalogue: &mut Film_catalogue, identificador: u64, categoria: String) {
        assert!(film_catalogue.films.contains(&identificador), ID_NO_EXISTE);

        let current_categoria = &mut film_catalogue.films.get_mut(&identificador).categoria;
        *current_categoria = categoria;
    }

    public fun update_protagonista(film_catalogue: &mut Film_catalogue, identificador: u64, protagonista: String) {
        assert!(film_catalogue.films.contains(&identificador), ID_NO_EXISTE);

        let current_protagonista = &mut film_catalogue.films.get_mut(&identificador).protagonista;
        *current_protagonista = protagonista;
    }

    public fun update_calificacion(film_catalogue: &mut Film_catalogue, identificador: u64, calificacion: u8) {
        assert!(film_catalogue.films.contains(&identificador), ID_NO_EXISTE);

        let current_calificacion = &mut film_catalogue.films.get_mut(&identificador).calificacion;
        *current_calificacion = calificacion;
    }



    
    public fun delete_film(film_catalogue: &mut Film_catalogue, identificador: u64) {
        assert!(film_catalogue.films.contains(&identificador), ID_NO_EXISTE);

        film_catalogue.films.remove(&identificador);
    }

    
    public fun delete_catalogue(film_catalogue: Film_catalogue) {
        let Film_catalogue { id, films: _ } = film_catalogue;
        id.delete();
    }

}