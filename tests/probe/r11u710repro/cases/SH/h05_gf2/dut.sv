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
module top (output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam logic [3:0] X = pk::f(i + 1);
    assign o[i] = X;
  end
endmodule
