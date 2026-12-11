module top (output logic [3:0] o);
  localparam [0:10] r = 11'b10110011101;
  assign o = r[4 +: 4];
endmodule
