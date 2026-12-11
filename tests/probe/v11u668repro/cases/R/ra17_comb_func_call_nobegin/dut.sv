module top(input logic [1:0] d, output logic q);
  function automatic logic f(input logic [1:0] x); begin return ^x; end endfunction
  generate
    always_comb q = f(d);
  endgenerate
endmodule
