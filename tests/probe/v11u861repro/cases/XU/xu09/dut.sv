module top;
  logic [7:0] a;
  initial wait ($my_f(a)) a = 0;
endmodule
