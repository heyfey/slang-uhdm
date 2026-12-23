// control of us03: the bare name
localparam int UNIT_K = 3;
module dut(input logic [5:0] a, output logic [5:0] z);
  assign z = a + UNIT_K;
endmodule
