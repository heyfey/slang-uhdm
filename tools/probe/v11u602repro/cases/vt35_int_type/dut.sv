module top(output logic o);
  localparam bit [1:-1] P = 3'b101;
  localparam int Q = P;
  assign o = Q[0];
endmodule
