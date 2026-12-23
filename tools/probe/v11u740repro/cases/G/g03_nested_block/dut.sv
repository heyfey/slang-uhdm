module dut #(parameter int W = 4) (input logic [3:0] a, output logic [3:0] o);
  typedef logic [W-1:0] box_t;
  for (genvar i = 0; i < 2; i++) begin : g
    begin : inner
      box_t v;
      assign v = a;
    end
  end
  assign o = g[0].inner.v;
endmodule
