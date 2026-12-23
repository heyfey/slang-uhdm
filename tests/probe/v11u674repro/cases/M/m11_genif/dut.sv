interface types;
  logic [3:0] v;
  modport mp (input v);
endinterface
interface pif (types t);
  logic [3:0] d;
  assign d = t.v;
endinterface
module top #(parameter int K = 1) (output logic [3:0] y);
  if (K == 1) begin : g
    types t ();
    pif p[2] (.t(t));
    assign y = p[1].d;
  end
endmodule
