module top #(parameter [10:0] r = 11'b10110011101) (output logic [3:0] o);
  assign o = r[7 -: 4];
endmodule
