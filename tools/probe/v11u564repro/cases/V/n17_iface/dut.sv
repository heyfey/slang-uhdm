// pass 564 verifier grid V n17_iface (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
interface ifc;
  logic [3:0] x;
  var type(x) t;
endinterface
module dut(output logic [7:0] z);
  ifc i();
  assign i.x = 4'h3;
  assign i.t = i.x;
  assign z = 8'(i.t);
endmodule
