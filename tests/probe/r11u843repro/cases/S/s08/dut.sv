module top(output [7:0] o);
  wire [7:0] a;
  assign a = "hi";
  assign o = a;
endmodule
