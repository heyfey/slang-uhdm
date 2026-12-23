module top #(parameter W = 8, parameter U = 8'(24)) (input logic [7:0] a, output logic y);
  assign y = a == U;
endmodule
