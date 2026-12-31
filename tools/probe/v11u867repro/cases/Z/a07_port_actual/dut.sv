module sub(input [15:0] i);
endmodule
module top;
  parameter [15:0] P = "ab";
  sub u(.i(P));
endmodule
