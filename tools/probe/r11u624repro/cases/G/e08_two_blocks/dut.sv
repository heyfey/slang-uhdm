package p;
  typedef struct packed { logic [7:0] a; int unsigned n; } s_t;
  localparam s_t B = '{a: 8'd2, n: 11};
endpackage
module kid #(parameter p::s_t C = p::B) (input logic s, output logic [31:0] o);
  if (1) begin : g
    assign o = C.n;
  end
  if (1) begin : h
    logic [C.n-1:0] x;
    assign x = '1;
  end
endmodule
module top(input logic s, output logic [31:0] o); kid k(.s(s), .o(o)); endmodule
