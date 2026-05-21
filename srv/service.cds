using sap.capire.bookshop as db from '../db/schema';

service Bookstore02 {
    entity Books as projection on db.Books;
    entity Authors2Books as projection on db.Authors2Books;
    entity Authors as projection on db.Authors;
}

annotate Bookstore02.Books with @odata.draft.enabled;