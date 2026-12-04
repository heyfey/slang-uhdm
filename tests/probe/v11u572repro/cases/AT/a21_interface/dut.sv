// v11u572 § atomTypedLitElabAdjust572: attack case
interface ifc;
  parameter byte P = 2'b11;
  logic s;
endinterface
module dut (output logic o);
  ifc i();
  assign o = i.s;
endmodule
