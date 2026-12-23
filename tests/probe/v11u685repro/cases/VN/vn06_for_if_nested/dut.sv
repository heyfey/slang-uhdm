interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module dut (input logic a, output logic [1:0] o);
  tys t();
  for (genvar i = 0; i < 2; ++i) begin : g
    if (i >= 0) begin : k
      fif x(t);
      fif y(t);
      assign x.v = a;
      assign y.v = a;
      assign o[i] = x.v ^ y.v;
    end
  end
endmodule
