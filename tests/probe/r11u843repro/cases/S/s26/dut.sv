module top(output [31:0] o);
  logic [8*4-1:0] a;
  assign a = "hi";
  assign o = a;
endmodule
