package p;
  class ph;
    typedef string q_t[int];
    extern static function int f();
  endclass
  function int ph::f();
    q_t loc;
    loc[1] = "a";
    return loc.num();
  endfunction
endpackage
module top; endmodule
