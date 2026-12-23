parameter int A = 5;
module top(output logic o);
  for (genvar k = 0; k < 2; k++) begin : g localparam M = A; end
  assign o = 1'b0;
endmodule
