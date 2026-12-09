package pk;
  localparam real Q = 0.25;
  localparam real W = 1.0;
endpackage
module dut(input logic i, input logic j, output logic o);
  import pk::Q;
  assign o = Q ? 1'b1 : 1'b0;
endmodule
