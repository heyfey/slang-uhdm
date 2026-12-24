module sub(output [31:0] y);
  function automatic int f(); int b; b = 2; return b; endfunction
  localparam logic [7:0] P = f();
  assign y = 0;
endmodule
module dut(output [31:0] y, z);
  sub u1(y);
  sub u2(z);
endmodule
