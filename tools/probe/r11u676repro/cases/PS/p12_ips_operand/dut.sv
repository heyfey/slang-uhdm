module top (output logic [3:0] o);
  localparam [10:0] r = 11'b10110011101;
  assign o = r[7 -: 4] + 4'd1;
endmodule
