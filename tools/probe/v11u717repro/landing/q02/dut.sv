package pt;
  parameter int LW = 64;
  parameter int RW = LW / 2;
  function automatic int half(input int n);
    return n / 2;
  endfunction
  typedef logic [RW-1:0][$clog2(RW)-1:0] perm_t;
  typedef logic [$bits(int)-1:0] word_t;
  typedef logic [$clog2(LW):0] cnt_t;
  function automatic logic [RW-1:0] perm(logic [RW-1:0] data, perm_t sel);
    for (int k = 0; k < 32; k++) perm[k] = data[sel[k]];
  endfunction
  function automatic cnt_t ones(word_t a, word_t b);
    automatic cnt_t c;
    automatic word_t x;
    x = a ^ b;
    c = '0;
    for (int k = 0; k < 32; k++) c = c + x[k];
    return c;
  endfunction
  task automatic bump(input cnt_t i, output cnt_t o);
    o = i + 1'b1;
  endtask
endpackage
module top import pt::*; (
  input logic [RW-1:0] d, input perm_t s, input word_t a, b,
  output logic [RW-1:0] p0, p1, output cnt_t n0, n1);
  cnt_t t;
  assign p0 = perm(d, s);
  assign p1 = perm(~d, s);
  assign n0 = ones(a, b);
  always_comb begin
    bump(n0, t);
    n1 = t;
  end
endmodule
