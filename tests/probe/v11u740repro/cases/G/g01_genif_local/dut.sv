module dut #(parameter int W = 4) (input logic [3:0] a, output logic [3:0] o);
  typedef logic [W-1:0] box_t;
  if (W > 2) begin : g
    box_t v;
    assign v = a;
  end
  assign o = g.v;
endmodule
