interface ifc;
  logic [3:0] d;
  logic v;
  modport mon(input d, input v);
endinterface

interface nif #(parameter int K = 1) (ifc.mon x);
  parameter int L = $bits(x.d);
  logic [L-1:0] q;
  modport mp(input q);
endinterface

module D (nif.mp m, output logic [m.L-1:0] o);
  assign o = m.q;
endmodule

module top;
  ifc i ();
  nif n (i);
  logic [3:0] o;
  if (1) begin : g
    D u (.m(n), .o(o));
  end
endmodule
