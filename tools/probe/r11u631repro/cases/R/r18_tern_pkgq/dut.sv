package pk;
  localparam real Q = 0.25;
endpackage
module dut(output logic o);
  assign o = pk::Q ? 1'b1 : 1'b0;
endmodule
