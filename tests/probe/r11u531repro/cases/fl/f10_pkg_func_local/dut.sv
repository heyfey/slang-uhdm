package q;
  parameter int unsigned R = 2;
  function automatic logic [31:0] f(input logic [31:0] x);
    int unsigned p [R];
    for (int i = 0; i < R; i++) p[i] = x + i;
    return p[0] ^ p[1];
  endfunction
endpackage
module top (input logic [31:0] d, output logic [31:0] o);
  assign o = q::f(d);
endmodule
