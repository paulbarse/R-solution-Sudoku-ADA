pragma Ada_2012;


package body resolutions is

   -----------------------
   -- estChiffreValable --
   -----------------------

   function estChiffreValable (g : in Type_Grille; v : Integer; c : Type_Coordonnee) return Boolean is
   begin
      if not caseVide(g, c) then
      		raise CASE_NON_VIDE;
      end if;
      return not (appartientChiffre(obtenirChiffresDUneLigne(g, obtenirLigne(c)), v) or
                    appartientChiffre(obtenirChiffresDUneColonne(g, obtenirColonne(c)), v) or
                    appartientChiffre(obtenirChiffresDUnCarre(g, obtenirCarre(c)), v));
   end estChiffreValable;


   -------------------------------
   -- obtenirSolutionsPossibles --
   -------------------------------

   function obtenirSolutionsPossibles
     (g : in Type_Grille; c : in Type_Coordonnee) return Type_Ensemble
   is
      e : Type_Ensemble := construireEnsemble;
   begin
      if not caseVide(g, c) then
         raise CASE_NON_VIDE;
      end if;

      for v in 1 .. 9 loop
         if estChiffreValable(g, v, c) then
            ajouterChiffre(e, v);
         end if;
      end loop;

      return e;
   end obtenirSolutionsPossibles;

   ------------------------------------------
   -- rechercherSolutionUniqueDansEnsemble --
   ------------------------------------------

   function rechercherSolutionUniqueDansEnsemble
     (resultats : in Type_Ensemble) return Integer
   is
      valeurUnique : Integer := 0;
      trouve : Boolean := False;
   begin
      for v in 1 .. 9 loop
         if appartientChiffre(resultats, v) then
            if trouve then
               raise PLUS_DE_UN_CHIFFRE;
            end if;
            valeurUnique := v;
            trouve := True;
         end if;
      end loop;

      if not trouve then
         raise ENSEMBLE_VIDE;
      end if;

      return valeurUnique;
   end rechercherSolutionUniqueDansEnsemble;




   --------------------
   -- resoudreSudoku --
   --------------------
   procedure resoudreSudoku (g : in out Type_Grille; trouve : out Boolean; cpt : out Integer) is
   pile : Pile_CasPossibles.Type_Pile := Pile_CasPossibles.construirePile; -- Pile pour stocker les cases
   etat : Type_CasPossible; -- Cas courant en cours de traitement
   coordonnee : Type_Coordonnee; -- Coordonnées d'une case
   valeur : Integer; -- Valeur à tester
      changement : Boolean; -- Indique si un changement a été effectué


begin
   trouve := False;
   changement := True;

   -- Initialiser la pile avec toutes les cases vides
   for numLigne in 1 .. 9 loop
      for numColonne in 1 .. 9 loop
         coordonnee := construireCoordonnees(numLigne, numColonne);
         if caseVide(g, coordonnee) then
            -- Empiler la case avec valeur 0 initiale
            pile := Pile_CasPossibles.empiler(pile, construireCasPossible(coordonnee, 0));
         end if;
      end loop;
   end loop;

   -- Résolution par backtracking
   while not Pile_CasPossibles.estVide(pile) loop
      etat := Pile_CasPossibles.dernier(pile);  -- Récupérer l'élément au sommet de la pile
      pile := Pile_CasPossibles.depiler(pile);  -- Retirer l'élément de la pile
      changement := False;

         coordonnee := obtenirCoordonne(etat);

      -- Si la case a une solution unique, on la résout
      if estChiffreUniquePossible(g, coordonnee) then
         valeur := obtenirValeurUnique(coordonnee);
         fixerChiffre(g, coordonnee, valeur, cpt);  -- Placer la valeur unique dans la grille
         changement := True;
         pile := Pile_CasPossibles.empiler(pile, construireCasPossible(coordonnee, valeur));
         exit;
      end if;

      -- Si la case n'a pas de valeur unique, tester toutes les valeurs possibles (1 à 9)
      for v in 1 .. 9 loop
         if estChiffreValable(g, v, coordonnee) then
            fixerChiffre(g, coordonnee, v, cpt);  -- Tester la valeur dans la case
            changement := True;
            -- Empiler la grille avec la nouvelle valeur
            pile := Pile_CasPossibles.empiler(pile, construireCasPossible(coordonnee, v));
            exit;  -- Si la valeur est valide, passer à la prochaine case
         end if;
      end loop;

      -- Si aucune valeur n'est trouvée pour cette case, revenir en arrière
      if not changement then
         viderCase(g, coordonnee);  -- Revenir à l'état précédent en vidant la case
      end if;

      -- Vérification si la grille est complétée
      if estRemplie(g) then
         trouve := True;
         exit;
      end if;
   end loop;
end resoudreSudoku;
















end resolutions;

