module child(a, b, a);
  input a;
  output b;
  assign b = a;
endmodule
module dut(input i, output o);
  child u0(i, o, i);
  child u1(.a(i), .b(o));
endmodule
