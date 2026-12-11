module child(a, b, , c);
  input a;
  output b;
  output c;
endmodule
module dut(input i, output o);
  wire w1, w2;
  child u(i, w1, );
endmodule
