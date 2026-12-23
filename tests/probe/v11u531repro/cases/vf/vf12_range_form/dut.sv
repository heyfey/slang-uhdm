module top #(parameter int unsigned R = 2) (input logic [31:0] d, output logic [31:0] o);
  function automatic logic [31:0] f(input logic [31:0] x);
    int unsigned p [0:R-1];
    for (int i = 0; i < R; i++) p[i] = x + i;
    return p[0] ^ p[1];
  endfunction
  assign o = f(d);
endmodule
