// package function with one call (f10 without the nesting)
package p;
  function automatic logic [1:0] inner(logic [1:0] g);
    logic [1:0] d;
    d[1] = g[0];
    d[0] = g[1];
    return d;
  endfunction
endpackage
module dut (output logic [1:0] z);
  import p::*;
  assign z = inner(2'b10);
endmodule
