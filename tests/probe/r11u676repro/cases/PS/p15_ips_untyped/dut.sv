module top (output logic [3:0] o);
  localparam r = 11'b10110011101;
  assign o = r[7 -: 4];
endmodule
