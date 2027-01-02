module top(input a, output b);
  parameter real RP = 1.5;
  bufif1 #(RP) g (b, a, a);
endmodule
