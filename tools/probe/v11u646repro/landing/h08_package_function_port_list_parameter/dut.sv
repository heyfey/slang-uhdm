package fp;
  function automatic int f(); int a, b; a = 1; b = 2; return b; endfunction
endpackage
module dut import fp::*; #(parameter int P = f()) (output [31:0] y);
  assign y = P;
endmodule
