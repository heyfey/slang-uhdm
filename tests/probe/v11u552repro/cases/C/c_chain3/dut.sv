parameter int A = 5;
parameter B = A;
parameter logic [7:0] C = B;
module top(output logic o);
  localparam M = C;
  assign o = 1'b0;
endmodule
