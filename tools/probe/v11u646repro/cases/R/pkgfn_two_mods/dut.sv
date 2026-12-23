package p;
  function automatic int f(); int a, b; a = 1; b = 2; return b; endfunction
endpackage
module a(output [31:0] y);
  localparam shortint P = p::f();
  assign y = P;
endmodule
module dut(output [31:0] y, z);
  localparam byte P = p::f();
  a u(z);
  assign y = P;
endmodule
