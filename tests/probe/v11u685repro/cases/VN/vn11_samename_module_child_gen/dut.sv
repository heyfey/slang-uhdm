interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module m (tys t, input logic a, output logic o);
  assign o = a;
endmodule
module dut (input logic a, output logic o, output logic o2);
  tys t();
  for (genvar i = 0; i < 1; ++i) begin : g
    m c (t, a, o);
    fif x(t);
    assign x.v = a;
    assign o2 = x.v;
  end
endmodule
