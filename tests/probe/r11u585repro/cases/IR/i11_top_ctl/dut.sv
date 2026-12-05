module dut #(parameter logic [7:0] P = 8'ha5) (input logic [2:0] x, output logic [1:0] o);
  assign o = P[x +: 2];
endmodule
