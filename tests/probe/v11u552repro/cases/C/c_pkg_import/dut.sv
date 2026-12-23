package pk; parameter int A = 5; endpackage
import pk::*;

module top(output logic o);
  localparam logic [3:0] M = A;
  assign o = 1'b0;
endmodule
