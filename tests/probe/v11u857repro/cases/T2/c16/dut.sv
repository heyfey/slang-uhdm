module top(input a, output y);
  parameter d = 3;
  wire #(1.5, 2) w = a;
  assign y = w;
endmodule
