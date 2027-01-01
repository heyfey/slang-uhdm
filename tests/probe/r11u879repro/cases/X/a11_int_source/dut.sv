module top(output real o);
  parameter integer P = 2;
  localparam real Q = P;
  assign o = Q;
endmodule
