module dut #(parameter int S = 3) (input logic [7:0] x, output logic [3:0][7:0] v);
  assign v = '{S, S + 1, x, S + 3};
endmodule
