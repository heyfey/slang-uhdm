module top #(parameter int K = 1)(output logic o);
  localparam bit [1:-K] P = 3'b101;
  assign o = P[0];
endmodule
