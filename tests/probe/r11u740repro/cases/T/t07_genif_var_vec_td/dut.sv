module dut (input logic [3:0] a, output logic [3:0] o);
  typedef logic [3:0] box_t;
  if (1) begin : g
    box_t v;
    assign v = a;
  end
  assign o = g.v;
endmodule
