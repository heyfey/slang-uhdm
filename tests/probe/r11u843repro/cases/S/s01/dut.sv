module top(output [31:0] o);
  wire [31:0] a;
  assign a = "hi";
  assign o = a;
endmodule
