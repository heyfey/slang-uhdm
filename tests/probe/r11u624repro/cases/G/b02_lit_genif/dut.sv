package p;
  typedef struct packed { logic [7:0] a; int unsigned n; } s_t;
  localparam s_t B = '{a: 8'd2, n: 11};
endpackage
module kid #(parameter p::s_t C = '{a: 8'd2, n: 11}) (output logic [31:0] o);
  if (1) begin : g
    assign o = C.n;
  end
endmodule
module top(output logic [31:0] o); kid k(.o(o)); endmodule
