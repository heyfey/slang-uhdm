interface ifc #(parameter string msg = "none");
  logic x;
endinterface
module dut (output logic y);
  ifc #(.msg("iface")) i();
  assign y = i.x;
endmodule
