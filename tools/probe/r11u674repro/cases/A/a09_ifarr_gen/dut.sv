interface types;
  logic [3:0] v;
endinterface
interface pif (types t);
  logic [3:0] d;
endinterface
module top (output logic [3:0] y);
  types t ();
  for (genvar r = 0; r < 1; r++) begin : g
    pif p[2] (t);
  end
  assign y = g[0].p[0].d;
endmodule
