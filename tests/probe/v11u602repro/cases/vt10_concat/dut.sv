module top(output logic o);
  localparam bit [{1'b1}:0] P = 2'b01;
  assign o = P[0];
endmodule
