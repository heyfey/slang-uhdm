module top (output logic [7:0] o);
  localparam logic [7:0] D = 8'h41;
  localparam logic [7:0] A [2] = '{default: D};
  assign o = A[0];
endmodule
