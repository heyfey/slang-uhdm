package p;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t PS = '{a: 4'd3, b: 4'd5};
endpackage
module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter int unsigned C = 10, parameter logic [7:0] V = 8'd10, parameter p::e_t E = p::E1, parameter int unsigned A [2] = '{10, 20}, parameter bit B = 1'b1, parameter int W = 8) (output logic [10:0] o);
  leaf #(.U(V == 8'd10))        l0 (.o(o[0]));
  leaf #(.U(E == p::E1))        l1 (.o(o[1]));
  leaf #(.U(A[0] == 10))        l2 (.o(o[2]));
  leaf #(.U(p::PS.a == 4'd3))   l3 (.o(o[3]));
  leaf #(.U(C + 1 == 11))       l4 (.o(o[4]));
  leaf #(.U($clog2(C) == 4))    l5 (.o(o[5]));
  leaf #(.U(10 == C))           l6 (.o(o[6]));
  leaf #(.U(B))                 l7 (.o(o[7]));
  leaf #(.U(B == 1'b1))         l8 (.o(o[8]));
  leaf #(.U(W > 4))             l9 (.o(o[9]));
  leaf #(.U(C[0] == 1'b0))      l10 (.o(o[10]));
endmodule
module dut (output logic [10:0] a, output logic [10:0] b);
  mid m0 (.o(a));
  mid #(.C(12), .V(8'd9), .E(p::E2), .A('{1, 2}), .B(1'b0), .W(2)) m1 (.o(b));
endmodule
