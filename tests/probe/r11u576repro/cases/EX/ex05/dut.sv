package base_pkg;
  typedef logic [3:0] nib_t;
  function automatic nib_t inc(nib_t x); return x + 4'd1; endfunction
endpackage
module dut (input base_pkg::nib_t a, output base_pkg::nib_t y);
  assign y = base_pkg::inc(a) ^ 4'd9;
endmodule
