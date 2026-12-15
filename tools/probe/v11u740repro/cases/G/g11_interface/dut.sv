interface ifc #(parameter int W = 4) ();
  typedef logic [W-1:0] box_t;
  for (genvar i = 0; i < 2; i++) begin : g
    box_t v;
  end
endinterface
module dut (input logic [3:0] a, output logic [3:0] o);
  ifc i0 ();
  assign i0.g[0].v = a;
  assign o = i0.g[0].v;
endmodule
