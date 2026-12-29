module top(input a, output y);
  parameter d = 3;
  wire #(1,2) w = a;
  assign y = w;
endmodule
