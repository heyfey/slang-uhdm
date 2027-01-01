module sub(input [63:0] T);
endmodule
module top;
  localparam [64:1] L = "T";
  sub u(.T(L));
endmodule
