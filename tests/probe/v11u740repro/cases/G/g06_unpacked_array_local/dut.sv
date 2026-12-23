module dut #(parameter int W = 4) (input logic [3:0] a, output logic [3:0] o);
  typedef logic [W-1:0] box_t;
  for (genvar i = 0; i < 2; i++) begin : g
    box_t v [2];
    assign v[0] = a;
    assign v[1] = ~a;
  end
  assign o = g[0].v[1];
endmodule
