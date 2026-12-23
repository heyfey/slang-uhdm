module top #(parameter [10:0] r = 11'd5 + 11'd1000) (output logic [3:0] o);
  assign o = r[7:4];
endmodule
