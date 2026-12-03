
module top(output logic o);
  localparam int A = 5;
  localparam logic [3:0] M = A;
  assign o = 1'b0;
endmodule
