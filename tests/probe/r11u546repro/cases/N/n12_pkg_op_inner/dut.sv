package gp;
  function automatic logic [1:0] outer(logic [1:0] g);
    logic [1:0] d;
    d[1] = g[0];
    d[0] = g[1] ^ g[0];
    return d;
  endfunction
  function automatic logic [1:0] inner(logic [1:0] g);
    logic [1:0] d;
    d[1] = g[0];
    d[0] = g[1];
    return d;
  endfunction
endpackage
module dut (input logic [1:0] a, b, output logic [1:0] x);
  import gp::*;
  assign x = outer(inner(a ^ b));
endmodule
