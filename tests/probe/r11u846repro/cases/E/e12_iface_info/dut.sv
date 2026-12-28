interface ifc;
  logic a;
  $info("x");
endinterface
module m(output logic o);
  ifc i();
  assign o = i.a;
endmodule
