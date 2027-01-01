module top(output [63:0] o);
  parameter S1 = "FIXED";
  localparam [64:1] T1 = S1;
  assign o = T1;
endmodule
