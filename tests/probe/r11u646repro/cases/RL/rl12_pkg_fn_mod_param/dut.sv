package p;
  function automatic int f(); int a, b; a = 1; b = 2; return b; endfunction
endpackage
module dut(output [31:0] y);
  localparam int P = p::f();
endmodule
