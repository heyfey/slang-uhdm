package pk;
  function automatic int unsigned w(int unsigned i);
    return i + 1;
  endfunction
  function automatic logic [3:0] g(int unsigned k);
    automatic logic [3:0] res;
    for (int i = 0; i < 4; i++) res[i] = (w(i) > k);
    return res;
  endfunction
  function automatic logic [3:0] f(int unsigned k);
    automatic logic [3:0] res;
    automatic logic [3:0] t;
    res = 4'b1010;
    t = g(k);
    for (int j = 0; j < 4; j++) res[j] |= t[j] & 1'b1;
    return res;
  endfunction
endpackage
module top #(parameter int E = 1) (output logic [3:0] o);
  if (E > 0) begin : g
    localparam logic [3:0] X = pk::f(2);
    assign o = X;
  end
endmodule
