module top;
  logic [7:0] a, x;
  initial if ($my_f(a) == 3) x = 1; else x = 0;
endmodule
