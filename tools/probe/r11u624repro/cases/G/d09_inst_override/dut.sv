package p;
  typedef struct packed { logic [7:0] a; int unsigned n; } s_t;
  localparam s_t B = '{a: 8'd2, n: 11};
endpackage
module sub #(parameter int W = 1) (output logic [31:0] o);
  assign o = W;
endmodule
module kid #(parameter p::s_t C = p::B) (input logic s, output logic [31:0] o);
  if (1) begin : g
    sub #(.W(C.n)) u(.o(o));
  end
endmodule
module top(input logic s, output logic [31:0] o); kid k(.s(s), .o(o)); endmodule
