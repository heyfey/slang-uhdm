module top (output logic [3:0] o);
  localparam logic signed [7:0] S = -8'sd100;
  assign o = S[6 -: 4];
endmodule
