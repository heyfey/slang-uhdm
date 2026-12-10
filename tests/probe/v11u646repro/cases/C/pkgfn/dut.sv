package p;
  function automatic int f(); int a, b; a = 6; b = 2; return a - b; endfunction
endpackage
module dut(output [31:0] y);
  localparam int P = p::f();
  assign y = P + 1;
endmodule
