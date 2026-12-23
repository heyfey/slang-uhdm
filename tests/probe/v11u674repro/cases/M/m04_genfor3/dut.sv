interface types;
  logic [3:0] v;
  modport mp (input v);
endinterface
interface pif (types t);
  logic [3:0] d;
  assign d = t.v;
endinterface
module top (output logic [3:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    types t ();
    pif p[2] (.t(t));
    assign y[i] = p[1].d;
  end
endmodule
