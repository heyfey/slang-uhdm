module sub #(parameter [64:1] T = "X", parameter [40:1] E = "FALSE") (output o);
  assign o = (T == "T") && (E == "TRUE");
endmodule
module top(output o);
  localparam [64:1] TBYTE_CTL_REG = "T";
  localparam [40:1] ENABLE_REG = "TRUE";
  sub #(.T(TBYTE_CTL_REG), .E(ENABLE_REG)) u(o);
endmodule
