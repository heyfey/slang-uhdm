interface tys; endinterface
interface fif (tys t);
  logic v;
endinterface
module dut #(parameter bit P = 1) (input logic a, output logic o);
  tys t();
  if (P) begin : g
    fif x(t);
    assign x.v = a;
    assign o = x.v;
  end else begin : h
    fif x(t);
    assign x.v = ~a;
    assign o = x.v;
  end
endmodule
