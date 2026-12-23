module m(a, b, a);
  input a;
  output b;
  assign b = a;
endmodule
module dut(input i, input j, output o);
  m u(i & j, o, i & j);
endmodule
