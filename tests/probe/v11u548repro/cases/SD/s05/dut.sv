package p;
  typedef struct packed { logic [6:0] b; logic t; } t;
endpackage
module dut(input logic [7:0] x, output logic [7:0] o);
  p::t a[2][3], b[4];
  always_comb begin
    a = '{default: x};
    b = '{default: x};
    o = a[1][2] ^ b[3];
  end
endmodule
