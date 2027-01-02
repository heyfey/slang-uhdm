module top(input a, output b);
  parameter real RP = 1.5;
  and #(RP) g (b, a, a);
endmodule
