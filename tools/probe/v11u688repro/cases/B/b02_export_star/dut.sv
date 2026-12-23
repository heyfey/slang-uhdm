package base_pkg;
  typedef logic [3:0] nib_t;
  function automatic nib_t inc(nib_t x); return x + 4'd1; endfunction
endpackage
package top_pkg;
  import base_pkg::*;
  export *::*;
  nib_t dummy_unused;
  function automatic nib_t use_inc(nib_t x); return inc(x); endfunction
endpackage
module dut import top_pkg::*; (input nib_t a, output nib_t y);
  assign y = inc(a);
endmodule
