module top(input a, output y);
  parameter d = 3;
  wire #(5) w = a;
  assign y = w;
endmodule
