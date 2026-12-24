interface ifc;
  logic [3:0] d;
  logic v;
  modport mon(input d, input v);
endinterface

interface fi (x, q);
  ifc.mon x;
  output logic [$bits(x.d)-1:0] q;
  assign q = x.d;
endinterface

module top;
  ifc i ();
endmodule
