module top #(parameter int unsigned W = 4, parameter int unsigned R = 2) (input logic [31:0] d, output logic [31:0] o);
  function automatic logic [31:0] f(input logic [31:0] x);
    int unsigned p [R][W];
    for (int r = 0; r < R; r++) for (int i = 0; i < W; i++) p[r][i] = x + i + r;
    return p[0][0] ^ p[1][3];
  endfunction
  assign o = f(d);
endmodule
