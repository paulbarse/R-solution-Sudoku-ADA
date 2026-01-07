package body TAD_Coordonnee is

   ----------------------------
   -- construireCoordonnees --
   ----------------------------

   function construireCoordonnees (ligne : Integer; colonne : Integer) return Type_Coordonnee is
      resultat : Type_Coordonnee; -- Déclare une variable pour stocker l'enregistrement
   begin
   -- Affectation explicite des champs
      resultat.ligne := ligne;
      resultat.colonne := colonne;
   -- Retourne l'enregistrement
      return resultat;
   end construireCoordonnees;


   ------------------
   -- obtenirLigne --
   ------------------

   function obtenirLigne (c : Type_Coordonnee) return Integer is
   begin
      return c.ligne; -- Retourne directement la valeur de ligne
   end obtenirLigne;

   --------------------
   -- obtenirColonne --
   --------------------

   function obtenirColonne (c : Type_Coordonnee) return Integer is
   begin
      return c.colonne;
   end obtenirColonne;

   -------------------
   -- obtenirCarre --
   -------------------

   function obtenirCarre (c : Type_Coordonnee) return Integer is
   begin
   return (3 * ((obtenirLigne(c) - 1) / 3)) + ((obtenirColonne(c) - 1) / 3) + 1;
   end obtenirCarre;


   ----------------------------
   -- obtenirCoordonneeCarre --
   ----------------------------

   function obtenirCoordonneeCarre
     (numCarre : Integer) return Type_Coordonnee
   is
   begin
      -- Retourner les coordonnées basées sur P4
      if numCarre = 1 then
         return construireCoordonnees(1, 1);
      elsif numCarre = 2 then
         return construireCoordonnees(1, 4);
      elsif numCarre = 3 then
         return construireCoordonnees(1, 7);
      elsif numCarre = 4 then
         return construireCoordonnees(4, 1);
      elsif numCarre = 5 then
         return construireCoordonnees(4, 4);
      elsif numCarre = 6 then
         return construireCoordonnees(4, 7);
      elsif numCarre = 7 then
         return construireCoordonnees(7, 1);
      elsif numCarre = 8 then
         return construireCoordonnees(7, 4);
      else
         return construireCoordonnees(7, 7);
      end if;
   end obtenirCoordonneeCarre;

end TAD_Coordonnee;

