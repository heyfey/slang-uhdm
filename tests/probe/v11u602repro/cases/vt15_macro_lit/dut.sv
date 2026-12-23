module top(output logic o);
`define WL 1
  localparam bit [`WL:0] P = 2'b01;
  assign o = P[0];
endmodule
