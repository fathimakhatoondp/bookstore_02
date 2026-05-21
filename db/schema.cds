using { cuid } from '@sap/cds/common';

namespace sap.capire.bookshop;

entity Books: cuid {
    title : String;
    Author : Association to many Authors2Books on Author.book = $self;
}
entity Authors2Books: cuid {
    book: Association to Books;
    author : Association to Authors;
}

entity Authors: cuid{
    name : String;
    age: Integer;
    Books : Association to many Authors2Books on Books.author = $self;
}