package pk;
  parameter int P = 1'b1;
endpackage
module dut(output logic [7:0] o);
  assign o = pk::P + 1'b1;
endmodule
