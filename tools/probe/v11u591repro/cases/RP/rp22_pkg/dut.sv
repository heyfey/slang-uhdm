package pk;
  parameter real R = 1.0e10;
endpackage
module dut(output logic [63:0] o);
  assign o = pk::R;
endmodule
