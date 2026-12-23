module top (output logic [3:0] o);
  localparam [10:0] r = 11'd5 + 11'd1000;
  assign o = r[7 -: 4];
endmodule
