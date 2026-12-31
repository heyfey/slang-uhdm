module top(output [15:0] o);
  parameter [8*2:1] P = "ab";
  assign o = P;
endmodule
