package pk;
  parameter int unsigned P = 5;
endpackage
module dut(output logic [25:0] o);
  assign o = pk::P;
endmodule
