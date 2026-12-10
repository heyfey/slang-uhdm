package p;
  function automatic int f(); int a, b; a = 6; b = 2; a -= b; return a; endfunction
endpackage
module dut(output [31:0] y);
  localparam int P = p::f();
endmodule
