module m #(parameter int unsigned R = 2) (input logic [31:0] d, output logic [31:0] o);
  function automatic logic [31:0] f(input logic [31:0] x);
    int unsigned p [R];
    for (int i = 0; i < R; i++) p[i] = x + i;
    return p[0] ^ p[1];
  endfunction
  assign o = f(d);
endmodule
module top (input logic [31:0] d, output logic [31:0] o1, o2);
  m #(.R(3)) u1 (.d, .o(o1));
  m u2 (.d, .o(o2));
endmodule
