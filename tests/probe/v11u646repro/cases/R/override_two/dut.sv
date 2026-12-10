module sub #(parameter int W = 1) (output [31:0] y);
  function automatic int f(); int a, b; a = 1; b = 2; return b; endfunction
  localparam shortint P = f();
  assign y = P + W;
endmodule
module dut(output [31:0] y, z);
  sub #(.W(2)) u1(y);
  sub #(.W(3)) u2(z);
endmodule
