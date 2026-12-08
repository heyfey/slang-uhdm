package p;
  typedef int unsigned w_t;
  typedef struct packed { logic [7:0] a; w_t n; } s_t;
  localparam s_t B = '{a: 8'd2, n: 11};
endpackage
module kid #(parameter p::s_t C = p::B) (output logic [31:0] o);
  if (1) begin : g
    assign o = C.n;
  end
endmodule
module top(output logic [31:0] o); kid k(.o(o)); endmodule
