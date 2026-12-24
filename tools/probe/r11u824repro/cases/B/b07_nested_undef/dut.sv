interface inner;
  logic q;
endinterface

interface ifo (inner t);
  logic v;
endinterface

module arb #(parameter int P) (ifo m, output logic o);
  assign o = m.v;
endmodule

module top;
  inner n ();
  ifo i (.t(n));
  logic o;
  if (0) begin : g
    arb #(.P(1)) u (.m(i), .o(o));
  end
endmodule
