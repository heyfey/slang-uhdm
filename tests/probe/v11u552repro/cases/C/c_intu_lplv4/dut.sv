parameter int unsigned A = 5;
module top(output logic o);
  localparam logic [3:0] M = A;
  assign o = 1'b0;
endmodule
