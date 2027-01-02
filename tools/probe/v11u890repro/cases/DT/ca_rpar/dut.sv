module top(input a, output b);
  parameter real RP = 1.5;
  assign #(RP) b = a;
endmodule
