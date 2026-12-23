interface ifc;
  logic [7:0] d;
  modport lo (input .x(d[3:0]));
  modport hi (input .x(d[7:4]));
endinterface
module c (ifc.lo i, output logic [3:0] o); assign o = i.x; endmodule
module top (output logic [3:0] o);
  ifc i();
  c u(.i(i), .o(o));
  assign i.d = 8'h5a;
endmodule
