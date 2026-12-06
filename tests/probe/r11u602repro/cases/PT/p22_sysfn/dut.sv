module top(output logic o);
  localparam bit [$clog2(4):0] P = 3'b101;
  assign o = P[0];
endmodule
