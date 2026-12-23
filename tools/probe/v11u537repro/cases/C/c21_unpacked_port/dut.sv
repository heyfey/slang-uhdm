module top #(parameter int W = 2) (input logic a_i [W:0], output logic b_o);
  assign b_o = a_i[0];
endmodule
