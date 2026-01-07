package body TAD_Pile is

   --------------------
   -- construirePile --
   --------------------

   function construirePile return Type_Pile is
      pile : Type_Pile; -- Variable locale pour stocker la pile vide
   begin
      pile.nb_elements := 0; -- Initialisation du compteur d'éléments
      return pile;           -- Retour de la pile vide
   end construirePile;


   -------------
   -- estVide --
   -------------

   function estVide (pile : in Type_Pile) return Boolean is
   begin
      return pile.nb_elements = 0; -- Retourne VRAI si la pile est vide
   end estVide;


   -------------
   -- dernier --
   -------------

   function dernier (pile : in Type_Pile) return T is
   begin
      -- Vérifie si la pile est vide
      if estVide(pile) then
         raise PILE_VIDE; -- Lève une exception si la pile est vide
      end if;

      -- Retourne l'élément le plus récent de la pile
      return pile.elements(pile.nb_elements);
   end dernier;


   -------------
   -- empiler --
   -------------

   function empiler (pile : in Type_Pile; e : in T) return Type_Pile is
      nouvellePile : Type_Pile := pile; -- Copie de la pile existante
   begin
      -- Vérifie si la pile est pleine
      if nouvellePile.nb_elements = TAILLE_MAX then
         raise PILE_PLEINE; -- Lève l'exception si la pile est pleine
      end if;

      -- Ajouter l'élément au sommet de la pile
      nouvellePile.nb_elements := nouvellePile.nb_elements + 1; -- Incrément du compteur
      nouvellePile.elements(nouvellePile.nb_elements) := e;    -- Placement de l'élément

      -- Retourne la pile mise à jour
      return nouvellePile;
   end empiler;


   -------------
   -- depiler --
   -------------

   function depiler (pile : in Type_Pile) return Type_Pile is
      nouvellePile:Type_Pile:=pile;
   begin
      -- Vérifie si la pile est vide
      if nouvellePile.nb_elements = 0 then
         raise PILE_VIDE; -- Lève l'exception si la pile est vide
      end if;

      -- Retirer l'élément en décrémentant le compteur
      nouvellePile.nb_elements := nouvellePile.nb_elements - 1;



      -- Retourne la pile mise à jour
      return nouvellePile;
   end depiler;


end TAD_Pile;
