package base_pkg;
  typedef logic [3:0] nib_t;
  function automatic nib_t inc(nib_t x); return x + 4'd1; endfunction
  function automatic logic [3:0] incl(logic [3:0] x); return x + 4'd1; endfunction
  function automatic int inci(int x); return x + 1; endfunction
  function automatic nib_t add2(nib_t x, nib_t z); return x + z; endfunction
endpackage
package top_pkg;
  import base_pkg::*;
  export base_pkg::nib_t;
  export base_pkg::inc;
  export base_pkg::incl;
  export base_pkg::inci;
  export base_pkg::add2;
endpackage
module dut import top_pkg::*; (input nib_t a, output nib_t [2:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    assign y[i] = inc(a);
  end
endmodule
