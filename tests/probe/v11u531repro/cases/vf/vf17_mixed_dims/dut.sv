module top #(parameter int unsigned R = 2) (input logic [31:0] d, output logic [31:0] o);
  function automatic logic [31:0] f(input logic [31:0] x);
    int p [2][R];
    p[0][0] = x; p[1][1] = x + 1;
    return p[0][0] ^ p[1][1];
  endfunction
  assign o = f(d);
endmodule
