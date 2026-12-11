module top (output logic [3:0] o);
  localparam [15:5] r = 11'b10110011101;
  assign o = r[12 -: 4];
endmodule
