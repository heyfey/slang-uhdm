package gf_pkg;
  function automatic logic [1:0] mul2(logic [1:0] g, logic [1:0] d);
    return g & d;
  endfunction
  function automatic logic [3:0] mul4(logic [3:0] gamma, logic [3:0] delta);
    logic [3:0] theta;
    logic [1:0] a, b, c;
    a          = mul2(gamma[3:2], delta[3:2]);
    b          = mul2(gamma[3:2] ^ gamma[1:0], delta[3:2] ^ delta[1:0]);
    c          = mul2(gamma[1:0], delta[1:0]);
    theta[3:2] = a ^ b;
    theta[1:0] = c ^ b;
    return theta;
  endfunction
endpackage
module dut (input logic [3:0] x, y, output logic [3:0] o);
  assign o = gf_pkg::mul4(x, y);
endmodule
