// landing 882 z02: actuals of a module no file defines: operations, concatenations and replications
module dut (input [7:0] a, input [7:0] b, input c, output [7:0] y, output z);
  parameter W = 8;
  parameter K = 2;
  nodef2 u0 (.p(a & b), .q({a, b}), .r({K{a}}), .s({W{1'b0}}), .t(~a), .u(a + K), .y(y), .z(z));
  nodef2 u1 (.p(W + K), .q(W), .r(K == 2), .s(c ? a : b), .t({4{c}}), .u({a[3:0], {K{1'b1}}, b[K]}), .y(), .z());
  nodef2 u2 (.p(8'hA5), .q(1'b1), .r("ab"), .s(-K), .t(W - 1), .u((a)), .y(y), .z(z));
endmodule
