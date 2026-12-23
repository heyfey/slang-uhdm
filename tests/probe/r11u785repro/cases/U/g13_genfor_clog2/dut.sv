// pass 785 grid U: a generate-scope ternary arm folded at a bound Lhs
module top #(parameter int P = 0) (input logic [31:0] a, output logic [31:0] o2 [3]);
  for (genvar i = 0; i < 3; i++) begin : gb
    logic [31:0] w;
    assign w = (P == 0) ? $clog2(33) : '0;
    assign o2[i] = w;
  end
endmodule
