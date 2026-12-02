package fr.tilleuls.mediatheque.catalogue;

import fr.tilleuls.mediatheque.model.Document;

import java.text.Normalizer;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Optional;

/**
 * Le catalogue des documents de la médiathèque.
 */
public class Catalogue {

    private record Entree(Document document, String titreNormalise) {
    }

    private final List<Entree> documents = new ArrayList<>();

    public synchronized void ajouter(Document document) {
        documents.add(new Entree(document, sansAccents(document.titre())));
    }

    public Optional<Document> parCode(String code) {
        return documents.stream()
                .map(Entree::document)
                .filter(document -> document.code().equals(code))
                .findFirst();
    }

    /**
     * Recherche par titre, sans tenir compte des majuscules ni des accents.
     *
     * @return au plus {@code maximum} documents, dans l'ordre du catalogue
     */
    public synchronized List<Document> rechercherParTitre(String texte, int maximum) {
        String recherche = sansAccents(texte);
        List<Document> resultats = new ArrayList<>();
        for (Entree entree : documents) {
            if (entree.titreNormalise().contains(recherche)) {
                resultats.add(entree.document());
                if (resultats.size() == maximum) {
                    break;
                }
            }
        }
        return resultats;
    }

    public int taille() {
        return documents.size();
    }

    static String sansAccents(String texte) {
        return Normalizer.normalize(texte, Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "")
                .toLowerCase(Locale.ROOT);
    }
}