module top(input logic a, output logic o);
  function automatic logic f(input logic v);
    struct {
      logic x;
      logic z;
    } k [1:0];
    k[0].x = v;
    return k[0].x;
  endfunction
  assign o = f(a);
endmodule
