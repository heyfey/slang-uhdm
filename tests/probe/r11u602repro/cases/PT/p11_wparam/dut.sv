module top #(parameter int W = 3)(output logic o);
  localparam bit [W-1:0] P = 3'b101;
  assign o = P[0];
endmodule
