// package functions, nested call with a constant actual (NestedFuncSameFormal shape)
package p;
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
module dut (output logic [1:0] z);
  import p::*;
  assign z = outer(inner(2'b10));
endmodule
