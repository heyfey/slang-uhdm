program top ();
  interface class ic;
    typedef logic [1:0] T;
  endclass
  class C;
    function ic::T g();
      return 0;
    endfunction
  endclass
endprogram
