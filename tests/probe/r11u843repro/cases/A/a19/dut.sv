module top(output [7:0] o);
  wire [7:0] w;
  assign w[3:0] = 6'h2e;
  assign w[7:4] = 4'h0;
  assign o = w;
endmodule
