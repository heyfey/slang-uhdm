module top #(parameter type T = real) (output logic [31:0] q);
  localparam T P = 3.0;
  assign q = P;
endmodule
