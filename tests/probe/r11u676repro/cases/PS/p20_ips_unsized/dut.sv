module top (output logic [3:0] o);
  localparam [10:0] r = 1693;
  assign o = r[7 -: 4];
endmodule
