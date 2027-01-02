module top(input a, output b);
  parameter real RP = 1.5;
  buf #(RP) g (b, a);
endmodule
