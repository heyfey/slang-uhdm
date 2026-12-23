module dut(input logic i, input logic j, output logic o);
  localparam real Q = 2.0;
  localparam real R = 0.0;
  assign o = Q ? (R ? 1'b1 : 1'b0) : 1'b1;
endmodule
