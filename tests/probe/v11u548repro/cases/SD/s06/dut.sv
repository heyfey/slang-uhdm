package p;
  typedef enum logic [1:0] { A, B, C } e_t;
endpackage
module dut(input logic [1:0] x, output logic [1:0] o);
  p::e_t m1[2][2];
  always_comb begin
    m1 = '{default: p::e_t'(x)};
    o = m1[1][1];
  end
endmodule
