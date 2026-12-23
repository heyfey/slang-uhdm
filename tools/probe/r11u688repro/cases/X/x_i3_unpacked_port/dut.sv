package base_pkg;
  typedef logic [3:0] nib_t;
  function automatic nib_t inc(nib_t x); return x + 4'd1; endfunction
endpackage
package top_pkg;
  import base_pkg::*;
  export base_pkg::nib_t;
  export base_pkg::inc;
endpackage
module leaf import top_pkg::*; (input nib_t a, output nib_t y);
  assign y = inc(a);
endmodule
module top import top_pkg::*; (input nib_t a, output nib_t y [3]);
  leaf u0(.a(a), .y(y[0]));
  leaf u1(.a(a), .y(y[1]));
  leaf u2(.a(a), .y(y[2]));
endmodule
