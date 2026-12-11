package pk;
  function automatic logic [3:0] f(input logic [3:0] v);
    logic [3:0] r;
    r = 4'd0;
    l1: if (v[0]) r = v;
    l2: for (int i = 0; i < 2; i++) r = r + 4'd1;
    return r;
  endfunction
endpackage
module top(input logic [3:0] a, output logic [3:0] o);
  always_comb o = pk::f(a);
endmodule
