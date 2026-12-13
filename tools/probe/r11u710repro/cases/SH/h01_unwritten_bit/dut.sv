package pk;
  function automatic logic [3:0] g(int unsigned k);
    automatic logic [3:0] res;
    res[0] = 1;
    return res;
  endfunction
  function automatic logic [3:0] f(int unsigned k);
    automatic logic [3:0] res;
    automatic logic [3:0] t;
    res = 4'b1010;
    t = g(k);
    res[1] |= t[0];
    return res ^ t;
  endfunction
endpackage
module top (output logic [3:0] o);
  localparam logic [3:0] X = pk::f(1);
  assign o = X;
endmodule
