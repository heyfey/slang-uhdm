module top(output [39:0] o);
  wire [39:0] a;
  assign a = {"AB", 8'h0};
  assign o = a;
endmodule
