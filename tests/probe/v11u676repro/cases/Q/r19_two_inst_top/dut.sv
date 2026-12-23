module top #(parameter logic [10:0] R = 11'b10110011101) (output logic [3:0] o);
  assign o = R[7 -: 4];
endmodule
