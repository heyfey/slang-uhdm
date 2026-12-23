module dut #(parameter int Depth = 8) (input logic i, output logic o);
  logic [$clog2(Depth):0] x;
  assign x = {i, i, i, i};
  assign o = x[0];
endmodule
