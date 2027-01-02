module top(input a, output b);
  wire [3:0] d;
  assign #d b = a;
endmodule
