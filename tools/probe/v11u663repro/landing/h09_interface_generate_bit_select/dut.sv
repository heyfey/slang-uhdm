interface ifc #(parameter bit [3:0] P = 4'b1010);
  logic [3:0] v;
  for (genvar i = 0; i < 4; i++) begin : g
    assign v[i] = P[i];
  end
endinterface
module top(output logic [3:0] o, output logic [3:0] p);
  ifc u ();
  ifc #(.P(4'b0011)) w ();
  assign o = u.v;
  assign p = w.v;
endmodule
