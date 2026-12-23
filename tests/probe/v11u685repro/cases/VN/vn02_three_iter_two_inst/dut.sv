interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module dut (input logic a, output logic [2:0] o, output logic [2:0] o2);
  tys t();
  for (genvar i = 0; i < 3; ++i) begin : g
    fif x(t);
    fif y(t);
    assign x.v = a;
    assign y.v = ~a;
    assign o[i] = x.v;
    assign o2[i] = y.v;
  end
endmodule
