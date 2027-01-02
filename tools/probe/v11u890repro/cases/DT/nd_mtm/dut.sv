module top(input a, output b);
  wire #(1:2:3) w = a;
  assign b = w;
endmodule
