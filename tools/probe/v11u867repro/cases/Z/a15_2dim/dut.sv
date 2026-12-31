module top(output [15:0] o);
  parameter [1:0][7:0] P = "ab";
  assign o = P;
endmodule
