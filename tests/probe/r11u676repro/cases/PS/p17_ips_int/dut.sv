module top (output logic [3:0] o);
  localparam int r = 1693;
  assign o = r[7 -: 4];
endmodule
