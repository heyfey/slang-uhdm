interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module leaf (tys types, input logic a, output logic o);
  for (genvar i = 0; i < 2; ++i) begin : g
    fif x(types);
    assign x.v = a;
  end
  fif y(types);
  assign y.v = a;
  assign o = g[1].x.v ^ y.v;
endmodule
module mid (tys types, input logic a, output logic [1:0] o);
  leaf l0 (.types(types), .a(a), .o(o[0]));
  if (1) begin : gw
    leaf l1 (types, a, o[1]);
  end
endmodule
module same (tys t, input logic a, output logic o);
  if (1) begin : g
    fif x(t);
    assign x.v = a;
    assign o = x.v;
  end
endmodule
module dut (input logic a, output logic [5:0] o);
  tys ti();
  tys tj();
  tys t();
  mid m0 (.types(ti), .a(a), .o(o[1:0]));
  mid m1 (.types(tj), .a(a), .o(o[3:2]));
  same s0 (.t(t), .a(a), .o(o[4]));
  same s1 (.t(ti), .a(a), .o(o[5]));
endmodule
