module sub(input [63:0] T, input [39:0] E, output o);
  assign o = T[0] & E[0];
endmodule
module top(output o);
  localparam [64:1] TBYTE_CTL_REG = "T";
  localparam [40:1] ENABLE_REG = "TRUE";
  sub u(.T(TBYTE_CTL_REG), .E(ENABLE_REG), .o(o));
endmodule
