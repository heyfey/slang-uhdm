package base_pkg;
  typedef logic [3:0] nib_t;
  function automatic nib_t inc(nib_t x); return x + 4'd1; endfunction
endpackage
package top_pkg;
  import base_pkg::*;
  export base_pkg::nib_t;
  export base_pkg::inc;
endpackage
module top import top_pkg::*; #(parameter bit E = 1) (input nib_t a, output nib_t y);
  if (E) begin : g
    assign y = inc(a);
  end else begin : h
    assign y = a;
  end
endmodule
