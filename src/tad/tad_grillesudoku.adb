package body TAD_grilleSudoku is

   ----------------------
   -- construireGrille --
   ----------------------

   function construireGrille return Type_Grille is
      g : Type_Grille;
   begin
   -- Initialiser toutes les cases à 0
      for i in 1 .. 9 loop
         for j in 1 .. 9 loop
            g(i, j) := 0;
         end loop;
      end loop;
      return g;
   end construireGrille;


   --------------
   -- caseVide --
   --------------

   function caseVide
     (g : in Type_Grille; c : in Type_Coordonnee) return Boolean
   is
   begin
      return g(obtenirLigne(c), obtenirColonne(c)) = 0;
   end caseVide;

   --------------------
   -- obtenirChiffre --
   --------------------

   function obtenirChiffre
     (g : in Type_Grille; c : in Type_Coordonnee) return Integer
   is
   begin
      if caseVide(g, c) then
         raise OBTENIR_CHIFFRE_NUL;
      end if;
      return g(obtenirLigne(c), obtenirColonne(c));
   end obtenirChiffre;

   --------------------
   -- nombreChiffres --
   --------------------

   function nombreChiffres (g : in Type_Grille) return Integer is
      cpt : Integer := 0;
   begin
   -- Parcourir toutes les coordonnées de la grille
      for i in 1 .. 9 loop
         for j in 1 .. 9 loop
            if not caseVide(g, construireCoordonnees(i, j)) then
               cpt := cpt + 1;
            end if;
         end loop;
      end loop;

      return cpt;
   end nombreChiffres;


   ------------------
   -- fixerChiffre --
   ------------------

   procedure fixerChiffre (g   : in out Type_Grille; c : in Type_Coordonnee; v : in Integer; cpt : in out Integer) is
   begin
   -- Vérifier si la case est vide, sinon lever une exception
      if not caseVide(g, c) then
         raise FIXER_CHIFFRE_NON_NUL;
      end if;

      -- Fixer le chiffre et incrémenter le compteur
      g(obtenirLigne(c), obtenirColonne(c)) := v;
      cpt := cpt + 1;
   end fixerChiffre;


   ---------------
   -- viderCase --
   ---------------

   procedure viderCase (g : in out Type_Grille; c : in out Type_Coordonnee) is
   begin
      if caseVide(g, c) then
         raise VIDER_CASE_VIDE;
      end if;
      g(obtenirLigne(c), obtenirColonne(c)) := 0;
   end viderCase;

   ----------------
   -- estRemplie --
   ----------------

   function estRemplie (g : in Type_Grille) return Boolean is
   begin
      -- Vérifier chaque case pour voir si elle est vide
      for i in 1 .. 9 loop
         for j in 1 .. 9 loop
            if caseVide(g, construireCoordonnees(i, j)) then
               return False;
            end if;
         end loop;
      end loop;

      -- Si aucune case n'est vide, la grille est remplie
      return True;
   end estRemplie;

   ------------------------------
   -- obtenirChiffresDUneLigne --
   ------------------------------

   function obtenirChiffresDUneLigne (g : in Type_Grille; numLigne : in Integer) return Type_Ensemble is
      e : Type_Ensemble := construireEnsemble;
   begin
      -- Parcourir les colonnes de la ligne spécifiée
      for j in 1 .. 9 loop
         if not caseVide(g, construireCoordonnees(numLigne, j)) then
            ajouterChiffre(e, obtenirChiffre(g, construireCoordonnees(numLigne, j)));
         end if;
      end loop;

      return e;
   end obtenirChiffresDUneLigne;


   --------------------------------
   -- obtenirChiffresDUneColonne --
   --------------------------------

   function obtenirChiffresDUneColonne (g : in Type_Grille; numColonne : in Integer) return Type_Ensemble is
   e : Type_Ensemble := construireEnsemble;
   begin
      -- Parcourir toutes les lignes de la colonne spécifiée
      for i in 1 .. 9 loop
         if not caseVide(g, construireCoordonnees(i, numColonne)) then
            ajouterChiffre(e, obtenirChiffre(g, construireCoordonnees(i, numColonne)));
         end if;
      end loop;

      return e;
   end obtenirChiffresDUneColonne;


   -----------------------------
   -- obtenirChiffresDUnCarre --
   -----------------------------

   function obtenirChiffresDUnCarre (g : in Type_Grille; numCarre : in Integer) return Type_Ensemble is
   e : Type_Ensemble := construireEnsemble;
   c : Type_Coordonnee := obtenirCoordonneeCarre(numCarre);
   begin
   -- Parcourir les 3x3 cases du carré
      for i in obtenirLigne(c) .. obtenirLigne(c) + 2 loop
         for j in obtenirColonne(c) .. obtenirColonne(c) + 2 loop
            if not caseVide(g, construireCoordonnees(i, j)) then
               ajouterChiffre(e, obtenirChiffre(g, construireCoordonnees(i, j)));
            end if;
         end loop;
      end loop;

      return e;
   end obtenirChiffresDUnCarre;


end TAD_grilleSudoku;
