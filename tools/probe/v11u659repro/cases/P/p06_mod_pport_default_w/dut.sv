module top #(parameter W = 8, parameter U = (W)'('b??1?_????)) (input logic [7:0] a, output logic y);
  assign y = a == U;
endmodule
