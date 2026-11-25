module dut #(parameter logic [3:-2] P = 6'h15) (input logic [5:0] s, output logic [5:0] w);
  assign w = s ^ P;
endmodule
