package pk;
  localparam real P = 0.25;
endpackage
module dut(input logic i, input logic j, output logic o);
  localparam real Q = pk::P;
  assign o = !Q;
endmodule
