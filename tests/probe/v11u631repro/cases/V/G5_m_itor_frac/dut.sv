module dut(input logic i, input logic j, output logic o);
  localparam real Q = $itor(1) / 2;
  assign o = !Q;
endmodule
