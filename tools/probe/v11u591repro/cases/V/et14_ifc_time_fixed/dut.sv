interface ifc;
  time a [2] = '{4'h1, 4'h2};
endinterface
module dut(output logic [63:0] o);
  ifc i();
  assign o = 0;
endmodule
