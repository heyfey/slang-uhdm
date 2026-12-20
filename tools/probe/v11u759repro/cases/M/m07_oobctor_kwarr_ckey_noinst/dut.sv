package pk;
  class ph;
    int n;
    extern function new();
  endclass
  function ph::new();
    bit x[ph];
    bit b;
    foreach (x[k]) b = x[k];
    n = b;
  endfunction
endpackage
module top;
endmodule
