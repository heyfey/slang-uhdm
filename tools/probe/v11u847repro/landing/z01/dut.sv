package ta; typedef logic [3:0] nib_t; typedef enum logic [1:0] {X, Y} e_t; endpackage
package tb; import ta::*; typedef nib_t alias_t; export ta::nib_t; endpackage
module y01 import ta::*; (input nib_t a, output tb::alias_t b);
  import tb::alias_t;
  nib_t r; e_t s; alias_t t;
  function automatic nib_t f(nib_t x); return x; endfunction
  assign b = f(a);
endmodule
