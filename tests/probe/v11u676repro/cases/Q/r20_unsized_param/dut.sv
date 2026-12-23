module top (output logic [3:0] o);
  localparam P = 'hAB;
  assign o = P[7:4];
endmodule
