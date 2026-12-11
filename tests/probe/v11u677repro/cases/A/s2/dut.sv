module child #(parameter P = 1) (a, b, , c);
  input a, b, c;
endmodule
module dut(input [1:0] i);
  child u(i[0], i[1]);
endmodule
