interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module dut (input logic a, output logic o);
  tys t();
  if (1) begin : g
    fif x(t);
    assign x.v = a;
  end
  assign o = g.x.v;
endmodule
