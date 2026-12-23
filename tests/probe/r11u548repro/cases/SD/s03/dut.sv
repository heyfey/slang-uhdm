package p;
  typedef enum logic [1:0] { A, B, C } e;
endpackage
module dut(input logic [1:0] x, output logic [1:0] o);
  p::e m1[2][3];
  always_comb begin
    m1 = '{default: p::e'(x)};
    o = m1[1][2];
  end
endmodule
