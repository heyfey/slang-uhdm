module top #(parameter int unsigned R = 2) (input logic [31:0] d, output logic [31:0] o);
  function logic [31:0] f(input logic [31:0] x);
    int p [R] = '{default: 0};
    p[0] = x;
    return p[0] ^ p[1];
  endfunction
  assign o = f(d);
endmodule
