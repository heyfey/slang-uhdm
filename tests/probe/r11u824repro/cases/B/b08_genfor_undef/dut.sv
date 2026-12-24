interface ifc;
  logic v;
  modport mon(input v);
endinterface

module arb #(parameter int P) (ifc.mon m [2:0], output logic o [2:0]);
  for (genvar k = 0; k < 3; k++) begin : map
    assign o[k] = m[k].v;
  end
endmodule

module top;
  ifc i [2:0] ();
  logic o [2:0];
  if (0) begin : g
    arb #(.P(1)) u (.m(i), .o(o));
  end
endmodule
