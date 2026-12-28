interface ifc;
  logic a;
  generate
  endgenerate
endinterface
module m(output logic o);
  ifc i();
  assign o = i.a;
endmodule
