module child #(parameter P = 1) (a, b, , c);
  input a, b, c;
endmodule
module dut(input i);
  child u(1'b0, i);
endmodule
