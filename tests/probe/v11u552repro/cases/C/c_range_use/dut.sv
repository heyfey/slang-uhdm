parameter int A = 5;
module top(output logic o);
  localparam int M = A;
  logic [M-1:0] r;
  assign o = r[0];
endmodule
