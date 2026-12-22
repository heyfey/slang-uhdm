// pass 785 grid U: a generate-scope ternary arm folded at a bound Lhs
module top #(parameter int P = 0) (input logic [31:0] a, output logic [31:0] o2);
  if (1) begin : gb
    assign o2 = (P == 0) ? ((P != 1) ? $clog2(33) : 32'd1) : '0;
  end
endmodule
