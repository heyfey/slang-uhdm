parameter byte A = 8'sd3;
module top(output logic o);
  localparam logic [3:0] M = A;
  assign o = 1'b0;
endmodule
