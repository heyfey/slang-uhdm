package p;
  typedef struct packed { logic [6:0] b; logic t; } t;
endpackage
module m(input logic [7:0] x, output logic [7:0] o);
  p::t r[2][2];
  always_comb begin
    r = '{default: x};
    o = r[0][1];
  end
endmodule
module dut(input logic [7:0] x, output logic [7:0] o, output logic [7:0] q);
  m u1 (.x(x), .o(o));
  m u2 (.x(~x), .o(q));
endmodule
