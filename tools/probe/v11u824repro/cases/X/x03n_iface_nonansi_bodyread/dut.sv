interface ifc;
  logic [3:0] d;
  logic v;
  modport mon(input d, input v);
endinterface

interface fi (x);
  ifc.mon x;
  logic w;
  assign w = x.v;
endinterface

module top;
  ifc i ();
endmodule
