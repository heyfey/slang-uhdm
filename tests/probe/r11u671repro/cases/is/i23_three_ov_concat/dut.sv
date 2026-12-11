module sub #(parameter N = 1, parameter [N-1:0][1:0][3:0] P = '0) (input logic [7:0] a, output logic [N-1:0] m);
  for (genvar i = 0; i < N; i++) begin : g
    assign m[i] = a == P[i];
  end
endmodule
module dut (input logic [7:0] a, output logic [1:0] m);
  sub #(.N(2), .P({8'h1, 8'h2})) u (.a(a), .m(m));
endmodule
