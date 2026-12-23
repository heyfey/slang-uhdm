package p;
  typedef struct packed { logic [6:0] b; logic t; } t;
endpackage
module dut(input logic [7:0] x, output logic [7:0] o);
  p::t m1[2][4];
  p::t m2[3];
  always_comb begin
    m1 = '{default: x};
    m2 = '{default: x};
    o = m1[1][3] ^ m2[2];
  end
endmodule
