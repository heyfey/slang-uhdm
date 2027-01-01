module top(output [63:0] o);
  parameter S1 = "FIXED";
  localparam T1 = S1;
  assign o = T1;
endmodule
