interface ifc; logic [1:0] v; endinterface
module top(input logic [1:0] x, output logic [1:0] o);
  ifc i();
  for (genvar g = 0; g < 2; g++) begin : g_in
    assign i.v[g] = x[g];
  end
  assign o = i.v;
endmodule
