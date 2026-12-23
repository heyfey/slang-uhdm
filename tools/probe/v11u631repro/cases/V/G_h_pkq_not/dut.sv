package pk;
  localparam real Q = 0.25;
  localparam real W = 1.0;
endpackage
module dut(input logic i, input logic j, output logic o);
  
  assign o = !pk::Q;
endmodule
