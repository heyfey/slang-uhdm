parameter int A = 5;
module top(output logic o);
  if (1) begin : g localparam int M = A; end
  assign o = 1'b0;
endmodule
