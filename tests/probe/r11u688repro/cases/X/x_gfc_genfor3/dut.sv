package base_pkg;
  typedef logic [3:0] nib_t;
  function automatic nib_t inc(nib_t x); return x + 4'd1; endfunction
endpackage
package top_pkg;
  import base_pkg::*;
  export base_pkg::nib_t;
  export base_pkg::inc;
endpackage
module top import top_pkg::*; (input nib_t a, output nib_t y0, output nib_t y1, output nib_t y2);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [3:0] t;
    assign t = inc(a);
  end
  assign y0 = g[0].t;
  assign y1 = g[1].t;
  assign y2 = g[2].t;
endmodule
