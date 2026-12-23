module c #(parameter int W = 4) (input logic [W-1:0] a, output logic [W-1:0] o);
  typedef logic [W-1:0] box_t;
  for (genvar i = 0; i < 2; i++) begin : g
    box_t v;
    assign v = a;
  end
  assign o = g[0].v;
endmodule
module dut (input logic [7:0] a, output logic [3:0] o1, output logic [7:0] o2);
  c #(.W(4)) u1 (.a(a[3:0]), .o(o1));
  c #(.W(8)) u2 (.a(a), .o(o2));
endmodule
