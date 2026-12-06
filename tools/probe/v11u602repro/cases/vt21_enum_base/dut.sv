module top(output logic o);
  localparam enum logic [1:-1] {EA = 0, EB = 1} P = EB;
  assign o = P[0];
endmodule
