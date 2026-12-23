module child(a, b, );
  input a, b;
endmodule
module dut(input i);
  child u(i, i);
endmodule
