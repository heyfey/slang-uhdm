module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  function automatic logic f(input [3:0] x);
    return x[0];
  endfunction
  assign o = f(P);
endmodule
