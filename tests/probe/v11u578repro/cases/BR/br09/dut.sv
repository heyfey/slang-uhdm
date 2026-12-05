module dut #(parameter [7:0] p = 8'h5) (input logic [2:0] x, output logic [1:0] y);
  assign y = p[x +: 2];
endmodule
