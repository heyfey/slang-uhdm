module dut #(parameter int Depth = 8) (input logic i, output logic o);
  logic x [$clog2(Depth):0];
  always_comb begin x[0] = i; o = x[0]; end
endmodule
