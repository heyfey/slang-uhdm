module top (output logic [3:0] o);
  localparam int B = 7;
  localparam [10:0] r = 11'b10110011101;
  assign o = r[B -: 4];
endmodule
