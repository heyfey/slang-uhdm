package p;
  typedef logic [3:0] box_t;
endpackage
module dut (input logic [3:0] a, output logic [3:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    p::box_t v;
    assign v = a;
  end
  assign o = g[0].v;
endmodule
