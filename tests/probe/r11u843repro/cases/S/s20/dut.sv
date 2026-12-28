module top(output [39:0] o);
  wire [39:0] a;
  assign #1 a = "AB";
  assign o = a;
endmodule
