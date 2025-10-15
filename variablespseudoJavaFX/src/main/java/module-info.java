module com.example.variablespseudo {
    requires javafx.controls;
    requires javafx.fxml;


    opens com.example.variablespseudo to javafx.fxml;
    exports com.example.variablespseudo;
}