module dut(input logic i, input logic j, output logic o);
  localparam real Q = 0.25;
  assign o = int'(Q) ? 1'b1 : 1'b0;
endmodule
