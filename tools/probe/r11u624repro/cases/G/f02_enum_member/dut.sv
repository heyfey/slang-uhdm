package p;
  typedef enum logic [1:0] {A, B2, C2} e_t;
  typedef struct packed { logic [7:0] a; e_t e; } s_t;
  localparam s_t B = '{a: 8'd2, e: B2};
endpackage
module kid #(parameter p::s_t C = p::B) (output logic [31:0] o);
  if (1) begin : g
    assign o = C.e;
  end
endmodule
module top(output logic [31:0] o); kid k(.o(o)); endmodule
