package pk;
  localparam int SH = 3;
  typedef logic [2:0] t3;
endpackage
module sink (input logic [5:0] d, input logic [2:0] e, output logic q);
  assign q = ^d ^ ^e;
endmodule
module y02 #(parameter int N = 2) (input logic [1:0] k, output logic [N-1:0] q, output logic [5:0] c0, c1, c2, output logic r);
  for (genvar g = 0; g < N; g++) begin : gb
    sink u ({3'b001 << 1, 3'b100 << 2}, {1'b1 << 1, 2'b11}, q[g]);
    logic [3:0] z;
    assign z = {2'b01 << 1, 2'b10};
  end
  assign c0 = {2'b11 << 1, 1'b1 << pk::SH, 3'b101};
  assign c1 = {3'sb101 << 1, 3'd5};
  assign c2 = {k, 2'b01 << 1, 2'b0z};
  sink v ({{2{1'b1 << 1}}, {2'b10, 2'b01 << 1}}, {pk::t3'(3'b001 << 1)}, r);
endmodule
