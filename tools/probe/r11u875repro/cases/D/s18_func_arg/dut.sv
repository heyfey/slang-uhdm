package pk;
  function automatic [3:0] f(input [3:0] x);
    return x;
  endfunction
endpackage

module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  assign o = pk::f(P);
endmodule
