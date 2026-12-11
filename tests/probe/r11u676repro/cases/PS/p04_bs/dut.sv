module top (output logic o);
  localparam [10:0] r = 11'b10110011101;
  assign o = r[7];
endmodule
