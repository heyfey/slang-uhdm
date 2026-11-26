module m #(parameter int N = 1) (input logic [7:0] a, output logic [$bits(logic [7:0])*N-1:0] p);
  assign p = {N{a}};
endmodule
module dut (input logic [7:0] a, output logic [15:0] p, output logic [7:0] q);
  m #(.N(2)) u1 (.a(a), .p(p));
  m u2 (.a(a), .p(q));
endmodule
