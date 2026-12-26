module top #(parameter [10:0] P = 1 << 5) (output logic [31:0] o);
  assign o = P;
endmodule
