module top(output logic o);
`define WO (2-1)
  localparam bit [`WO:0] P = 2'b01;
  assign o = P[0];
endmodule
