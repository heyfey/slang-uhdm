module top(input enum logic [1:0] {A, B} p, output logic o);
  function automatic logic f(input logic [1:0] x);
    return x == B;
  endfunction
  assign o = f(p);
endmodule
