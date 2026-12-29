module top(input a, output y);
  parameter d = 3;
  wire w;
  assign #(5) w = a;
  assign y = w;
endmodule
