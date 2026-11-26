module dut #(parameter int P = 3) (input logic [7:0] x, output logic [3:0][7:0] w);
  assign w = '{P, 8'h1, x, 3};
endmodule
