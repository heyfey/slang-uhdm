interface ifc;
  logic v;
endinterface
extern module m(ifc p);
module top;
  ifc f();
  m i(.p(f));
endmodule
