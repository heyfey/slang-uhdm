module top(input a, output b);
  wire [3:0] wn;
  wire #(wn) w = a;
  assign b = w;
endmodule
