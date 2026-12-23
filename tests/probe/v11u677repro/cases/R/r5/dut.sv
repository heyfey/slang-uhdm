module m(a, b, a, c);
  input a;
  output b;
  input c;
  assign b = a & c;
endmodule
module dut(input i, input j, output o);
  m u(i & j, o, i);
endmodule
