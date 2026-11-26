package p;
  typedef logic [7:0] w_t;
endpackage
module dut(input logic [7:0] x, output logic [7:0] o);
  p::w_t m1[2][4];
  always_comb begin
    m1 = '{default: x};
    o = m1[1][3];
  end
endmodule
