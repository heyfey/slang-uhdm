module child(a, , b);
  input a;
  output b;
  assign b = a;
endmodule
module dut(input i, output [1:0] o);
  child u[1:0](i, , o);
endmodule
