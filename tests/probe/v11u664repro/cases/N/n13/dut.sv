interface ifc(wire a);
endinterface
module dut(input logic x);
  ifc i(.a(x));
endmodule
