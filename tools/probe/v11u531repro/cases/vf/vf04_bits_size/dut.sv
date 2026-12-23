module top #(parameter type T = logic [3:0]) (input logic [31:0] d, output logic [31:0] o);
  function automatic logic [31:0] f(input logic [31:0] x);
    int unsigned p [$bits(T)];
    for (int i = 0; i < $bits(T); i++) p[i] = x + i;
    return p[0] ^ p[1];
  endfunction
  assign o = f(d);
endmodule
