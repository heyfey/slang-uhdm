interface ifc;
  logic [1:0] v;
  modport mon(input v);
endinterface

module arb #(parameter int N = 2, parameter bit [1:0] P [N-1:0]) (ifc.mon m, output logic o);
  logic [1:0] sel;
  always_comb begin
    sel = '0;
    for (int i = 0; i < N; i++)
      if (m.v[i]) sel = P[i];
  end
  assign o = sel[0];
endmodule

module top;
  ifc i ();
  logic o;
  if (0) begin : g
    arb #(.P('{2'd1, 2'd2})) u (.m(i), .o(o));
  end
endmodule
