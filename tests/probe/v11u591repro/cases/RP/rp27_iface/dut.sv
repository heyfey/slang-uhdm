interface ifc;
  parameter real R = 1.0e10;
endinterface
module dut(output logic [31:0] o);
  ifc i();
  assign o = 0;
endmodule
