// interface and modport child twice
interface ifc;
  logic v;
  modport m(input v);
endinterface
module child(ifc.m i, output logic y);
  assign y = i.v;
endmodule
module top(output logic y, output logic z);
  ifc u();
  child c0(.i(u), .y(y));
  child c1(.i(u), .y(z));
endmodule
