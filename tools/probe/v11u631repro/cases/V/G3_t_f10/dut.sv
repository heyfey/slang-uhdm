module dut(input logic i, input logic j, output logic o);
  localparam real Q = $itor(3);
  assign o = Q ? 1'b1 : 1'b0;
endmodule
