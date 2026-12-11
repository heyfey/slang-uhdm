module top #(parameter N = 2, parameter W = 4, parameter [N-1:0][W-1:0] P = 8'h5a) (output logic [7:0] o);
  assign o = P;
endmodule
