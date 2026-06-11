package sn.bouya.gestion_depense_jee.util;

import java.util.ArrayList;
import java.util.List;

public class ValidatorUtil {

    private final List<String> erreurs = new ArrayList<>();

    public ValidatorUtil required(String valeur, String champ) {
        if (valeur == null || valeur.trim().isEmpty())
            erreurs.add(champ + " est obligatoire");
        return this;
    }

    public ValidatorUtil maxLength(String valeur, int max, String champ) {
        if (valeur != null && valeur.length() > max)
            erreurs.add(champ + " dépasse " + max + " caractères");
        return this;
    }

    public ValidatorUtil minLength(String valeur, int min, String champ) {
        if (valeur != null && valeur.length() < min)
            erreurs.add(champ + " doit contenir au moins " + min + " caractères");
        return this;
    }

    public ValidatorUtil email(String valeur) {
        if (valeur != null && (!valeur.contains("@") || !valeur.contains(".")))
            erreurs.add("Email invalide");
        return this;
    }

    public ValidatorUtil montant(String valeur) {
        if (valeur == null || valeur.trim().isEmpty()) {
            erreurs.add("Montant est obligatoire");
            return this;
        }
        try {
            double montant = Double.parseDouble(valeur);
            if (montant <= 0)
                erreurs.add("Montant doit être supérieur à 0");
        } catch (NumberFormatException e) {
            erreurs.add("Montant doit être un nombre valide");
        }
        return this;
    }

    public ValidatorUtil date(String valeur) {
        if (valeur == null || valeur.trim().isEmpty())
            erreurs.add("Date est obligatoire");
        return this;
    }

    public boolean hasErrors() { return !erreurs.isEmpty(); }
    public String getErrors()  { return String.join(", ", erreurs); }
}