module top(input a, output b);
  parameter real RP = 1.5;
  wire #(RP) w = a;
  assign b = w;
endmodule
