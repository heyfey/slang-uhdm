module top(output logic o);
  localparam bit [1:-1][0:3] P = 12'hc3a;
  assign o = P[1][0];
endmodule
