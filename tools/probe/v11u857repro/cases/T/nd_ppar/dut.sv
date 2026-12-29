module top(input a, output y);
  parameter d = 3;
  wire #(d) w = a;
  assign y = w;
endmodule
