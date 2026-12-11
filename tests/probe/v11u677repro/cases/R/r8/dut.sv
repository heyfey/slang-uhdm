module m(a, b, a);
  input a;
  output b;
  assign b = a;
endmodule
module dut(input i, output o);
  m u(.a(i), .b(o));
endmodule
