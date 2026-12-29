module top(input a, output y);
  localparam d = 0;
  assign #(d) y = a;
endmodule
