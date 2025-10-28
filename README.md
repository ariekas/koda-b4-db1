# ERD sistem perpustakaan

Gambaran erd untuk sistem perpustakaan yang berisi fungsi untuk meminjam buku

## Preview
```mermaid
erDiagram
book{
    int id
    string title
    string description
    string serial_number
    string author
    string publisher
    date publish_date
    int bookshelfId
}

bookShelf{
    int id
    int number_of_books
}

category_book{
    int id
    string name
    int bookId
}

officer{
    int id
    string name
    string phone_number
    string address 
}

student{
    int id
    string name
    string number_member
    string type 
}

borrow{
    int id
    int officerId
    int studentId
    int bookId
    date borrowing_date
    date return_date
    string status
}

bookShelf||--o{book : berisi
book||--|{category_book : mempunyai
borrow||--o{student : meminjam
borrow||--o{officer : meminjamkan
borrow||--o{book : berisi


```