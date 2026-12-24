interface ifc;
  logic [3:0] d;
  logic v;
  modport mon(input d, input v);
endinterface

module A #(parameter int N = 1) (ifc.mon m, output logic [$bits(m.d)-1:0] o);
  if (N > 0) begin : g
    B #(.N(N - 1)) b (.m(m), .o(o));
  end
endmodule

module B #(parameter int N = 1) (ifc.mon m, output logic [$bits(m.d)-1:0] o);
  A #(.N(N)) a (.m(m), .o(o));
endmodule
