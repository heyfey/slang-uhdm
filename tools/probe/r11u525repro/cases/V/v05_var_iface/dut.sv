// § defVarKwNoNetType525 (residue, tools/probe/r11u525repro/README.md)
interface ifc;
  var logic [3:0] v;
endinterface
module dut(input logic [3:0] a, output logic [3:0] y);
  ifc i();
  assign i.v = a;
  assign y = i.v;
endmodule
