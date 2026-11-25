interface ifc;
  (* keep *) logic [7:0] m [0:3];
endinterface
module dut(input [1:0] a, output logic [7:0] q);
  ifc i();
  assign q = i.m[a];
endmodule
