interface types;
  logic [3:0] v;
endinterface
interface pif (types t);
  logic [3:0] d;
endinterface
module ch (output logic [3:0] y);
  types t ();
  pif p[2] (t);
  assign y = p[0].d;
endmodule
module top #(parameter int K = 1) (output logic [3:0] y0, output logic [3:0] y1, output logic [3:0] z [2], output logic [3:0] q);
  ch u0(.y(y0));
  ch u1(.y(y1));
  for (genvar i = 0; i < 2; i++) begin : g
    types t ();
    pif p[2] (t);
    assign z[i] = p[1].d;
  end
  if (K == 1) begin : h
    types t ();
    pif p[2] (t);
    assign q = p[0].d;
  end
endmodule
