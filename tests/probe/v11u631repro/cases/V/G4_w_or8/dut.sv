module dut(input logic i, output logic [7:0] o);
  localparam real Q = 0.25;
  assign o = Q || i;
endmodule
