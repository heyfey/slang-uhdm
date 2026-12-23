module dut #(parameter int W = 4) (input logic [2*W-1:0] a, output logic [2*W-1:0] o);
  typedef logic [1:0][W-1:0] box_t;
  box_t v;
  assign v = a;
  assign o = v;
endmodule
