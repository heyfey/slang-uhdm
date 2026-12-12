package base_pkg;
  typedef logic [3:0] nib_t;
  function automatic nib_t inc(nib_t x); return x + 4'd1; endfunction
endpackage
package top_pkg;
  import base_pkg::*;
  export base_pkg::nib_t;
  export base_pkg::inc;
endpackage
module dut (input logic [3:0] a, output logic [3:0] y);
  import top_pkg::*;
  assign y = inc(a);
endmodule
