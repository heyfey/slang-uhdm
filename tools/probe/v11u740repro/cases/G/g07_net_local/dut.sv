module dut #(parameter int W = 4) (input logic [3:0] a, output logic [3:0] o);
  typedef logic [W-1:0] box_t;
  for (genvar i = 0; i < 2; i++) begin : g
    wire box_t n;
    assign n = a;
  end
  assign o = g[1].n;
endmodule
