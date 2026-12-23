localparam bit [1:-1] P = 3'b101;
module top(output logic o);
  assign o = P[0];
endmodule
