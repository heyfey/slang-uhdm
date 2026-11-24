module top #(parameter int unsigned W = 4) (input logic [31:0] d, output logic [31:0] o);
  typedef int unsigned perm_t [W];
  assign o = pack(3) ^ d;
  function automatic logic [31:0] pack(input int unsigned seed);
    perm_t p;
    for (int unsigned i = 0; i < W; i++) p[i] = (i + seed) % W + 4 * i;
    return p[0] | (p[1] << 8) | (p[2] << 16) | (p[3] << 24);
  endfunction
endmodule
