module top;
  logic [7:0] a;
  initial if ($my_f(a) != 10) $display("x");
endmodule
