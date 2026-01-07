package body TAD_CasPossible is

   ---------------------------
   -- construireCasPossible --
   ---------------------------

   function construireCasPossible (c : Type_Coordonnee; v : Integer) return type_CasPossible is
      cas_poss : type_CasPossible;
   begin
      cas_poss.caseGrille := c;
      cas_poss.valeurPossible := v;
      return cas_poss;
   end construireCasPossible;

   ----------------------
   -- obtenirCoordonne --
   ----------------------

   function obtenirCoordonne (cp : Type_CasPossible) return Type_Coordonnee is
   begin
      return cp.caseGrille;
   end obtenirCoordonne;

   -------------------
   -- obtenirValeur --
   -------------------

   function obtenirValeur (cp : Type_CasPossible) return Integer is
   begin
      return cp.ValeurPossible;
   end obtenirValeur;

end TAD_CasPossible;
