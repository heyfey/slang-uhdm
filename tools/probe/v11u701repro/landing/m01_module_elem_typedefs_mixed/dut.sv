package pk;
  typedef logic [3:0] nib_t;
  typedef logic signed [7:0] sb_t;
  typedef nib_t alias_t;
  typedef logic [1:0][3:0] two_t;
  typedef logic one_t;
endpackage
module ch import pk::*; #(parameter int N = 2) (input nib_t d [N], output nib_t q [N], output sb_t s);
  nib_t st [N][2];
  sb_t acc [3];
  alias_t al [N];
  two_t tw [2];
  one_t fl [N];
  pk::nib_t qual [N];
  nib_t plain;
  for (genvar g = 0; g < N; g++) begin : gl
    nib_t loc [2];
    assign loc[0] = d[g];
    assign loc[1] = ~d[g];
    assign st[g][0] = loc[0];
    assign st[g][1] = loc[1];
    assign al[g] = st[g][0] ^ st[g][1];
    assign fl[g] = ^al[g];
    assign qual[g] = al[g];
    assign q[g] = qual[g] & {4{fl[g]}};
  end
  assign tw[0] = {d[0], d[1]};
  assign tw[1] = ~tw[0];
  assign plain = tw[1][0];
  always_comb begin
    acc[0] = 8'sd1;
    acc[1] = acc[0] + sb_t'(plain);
    acc[2] = acc[1] <<< 1;
  end
  assign s = acc[2];
endmodule
module top (input pk::nib_t a [2], input pk::nib_t b [3], output pk::nib_t x [2], output pk::nib_t y [3], output pk::sb_t s0, output pk::sb_t s1);
  ch u0 (.d(a), .q(x), .s(s0));
  ch #(.N(3)) u1 (.d(b), .q(y), .s(s1));
endmodule
