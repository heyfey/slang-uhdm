interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module rt (tys t, input logic a, output logic [2:0] o);
  for (genvar i = 0; i < 3; ++i) begin : g
    fif x(t);
    assign x.v = a;
    assign o[i] = x.v;
  end
endmodule
module dut (input logic a, output logic [2:0] o, output logic [2:0] o2);
  tys ti();
  tys tj();
  rt u (ti, a, o);
  rt w (tj, a, o2);
endmodule
