package base_pkg;
  typedef logic [3:0] nib_t;
  function automatic nib_t inc(nib_t x); return x + 4'd1; endfunction
endpackage
package top_pkg;
  import base_pkg::*;
  export base_pkg::nib_t;
  export base_pkg::inc;
endpackage
module dut import top_pkg::*; (input nib_t a, output nib_t y);
  assign y = base_pkg::inc(a);
endmodule
