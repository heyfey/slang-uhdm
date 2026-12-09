localparam real Q = 0.25;
module dut(input logic i, input logic j, output logic o);
  
  assign o = Q || i;
endmodule
