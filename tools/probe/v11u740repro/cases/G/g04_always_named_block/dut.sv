module dut #(parameter int W = 4) (input logic [3:0] a, output logic [3:0] o);
  typedef logic [W-1:0] box_t;
  always_comb begin : b
    box_t v;
    v = a;
    o = v;
  end
endmodule
