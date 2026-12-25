interface ifc;
  logic v;
  modport mon(input v);
endinterface

module arb #(parameter int unsigned N = 2, parameter bit P [N-1:0] = '{1'b1, 1'b0}) (ifc.mon m, output logic o);
  typedef logic sel_t [N-1:0];
  function automatic sel_t f(logic val [N-1:0]);
    for (int unsigned i = 0; i < N; i++) f[i] = val[i];
  endfunction
  assign o = m.v;
endmodule

module top;
  ifc i ();
  logic o;
  if (0) begin : g
    arb #(.P('{1'b1, 1'b0})) u (.m(i), .o(o));
  end
endmodule
