package q;
  localparam int P = 5;
endpackage
module dut (output int a);
  import q::*;
  function int f();
    f = P;
  endfunction
  assign a = f();
endmodule
