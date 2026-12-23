package p;
  typedef struct packed { logic [7:0] a; int unsigned n; } s_t;
endpackage
module kid #(parameter p::s_t C = '{a: 8'h2, n: 11}) (output logic [7:0] o);
  if (1) begin : g
    assign o = C.a + 8'd1;
  end
endmodule
module top(output logic [7:0] o); kid k(.o(o)); endmodule
