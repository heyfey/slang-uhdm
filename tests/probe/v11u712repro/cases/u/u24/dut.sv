package q;
  localparam int P = 5;
endpackage
module dut (output int a);
  import q::*;
  function int f(); f = q::P; endfunction
  int v;
  always_comb v = f();
  assign a = f();
endmodule
