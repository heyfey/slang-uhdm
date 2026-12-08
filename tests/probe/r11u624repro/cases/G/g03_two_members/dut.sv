package p;
  typedef struct packed { int unsigned a; int unsigned n; } s_t;
  localparam s_t B = '{a: 2, n: 11};
endpackage
module kid #(parameter p::s_t C = p::B) (output logic [31:0] o, output logic [31:0] o2);
  if (1) begin : g
    assign o = C.n;
    assign o2 = C.a;
  end
endmodule
module top(output logic [31:0] o, output logic [31:0] o2); kid k(.o(o), .o2(o2)); endmodule
