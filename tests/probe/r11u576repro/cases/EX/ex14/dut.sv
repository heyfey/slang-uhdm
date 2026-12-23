package base_pkg;
  typedef logic [3:0] nib_t;
  function automatic nib_t inc(nib_t x); return x + 4'd1; endfunction
endpackage
module dut import base_pkg::*; (input nib_t a, input nib_t b, output nib_t y);
  localparam nib_t K = 4'd3;
  assign y = (inc(a) ^ 4'd9) + 4'd1;
endmodule
