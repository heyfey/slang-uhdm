interface ifc;
  logic [3:0] d;
  logic v;
  modport mon(input d, input v);
endinterface

interface nif (ifc.mon x);
  localparam int L = $bits(x.d);
  logic [L-1:0] q;
  modport mp(input q);
endinterface

module D (nif.mp m, output logic [m.L-1:0] o);
  assign o = m.q;
endmodule

module top;
  ifc i ();
  nif n [2] (i);
  logic [3:0] o;
  D u (.m(n[0]), .o(o));
endmodule
