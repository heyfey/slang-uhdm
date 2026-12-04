module sub(input logic a, output wire o);
  xor g(o, a, 1'b1);
endmodule
module dut(input logic a, output wire o1, o2);
  sub u1(a, o1);
  sub u2(.a(a), .o(o2));
endmodule
