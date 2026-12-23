package p;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  localparam s_t D = '{a: 2'b10, b: 1'b1};
endpackage
module top(output logic [5:0] o);
  p::s_t v [2];
  initial begin
    v = '{default: p::D};
    v[1] = '{default: p::D};
  end
  assign o = {v[1], v[0]};
endmodule
