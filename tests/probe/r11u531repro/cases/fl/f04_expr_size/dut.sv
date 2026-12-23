module top #(parameter int unsigned R = 2) (input logic [31:0] d, output logic [31:0] o);
  function automatic logic [31:0] f(input logic [31:0] x);
    int unsigned p [R*2];
    for (int i = 0; i < R*2; i++) p[i] = x + i;
    return p[0] ^ p[3];
  endfunction
  assign o = f(d);
endmodule
