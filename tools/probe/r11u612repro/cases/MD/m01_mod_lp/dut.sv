module top(output logic [2:0] o);
  localparam bit [1:0][2:0] P = {3'b011, 3'b101};
  assign o = P[1];
endmodule
