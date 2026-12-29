module top(input a, output y);
  parameter d = 3;
  wire #(0.5:1.5:2.5) w = a;
  assign y = w;
endmodule
