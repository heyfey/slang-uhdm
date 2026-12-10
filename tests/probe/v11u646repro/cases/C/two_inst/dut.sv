module sub(output [31:0] y);
  function automatic int f(); int a, b; a = 6; b = 2; return a - b; endfunction
  localparam int P = f();
  assign y = P + 1;
endmodule
module dut(output [31:0] y, z);
  sub u1(y);
  sub u2(z);
endmodule
