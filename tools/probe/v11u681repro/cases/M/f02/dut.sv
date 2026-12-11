package pk;
  function automatic int PF(input int a [0:2]);
    PF = 0;
    if (a[2] > 1) PF = a[2];
  endfunction
endpackage
module ch #(parameter int T [0:2] = '{1, 2, 3})(output int o);
  function automatic int F(input int a [0:2], input int k);
    F = k;
    if (a[1] > k) F = a[1];
  endfunction
  function automatic int G(input logic [7:0] b [3], input int a [0:2]);
    G = 0;
    if (b[0] > 8'd4 && a[0] < 5) G = b[0] + a[2];
  endfunction
  function automatic int H(input int a [0:2]);
    H = F(a, 0);
  endfunction
  localparam logic [7:0] B [3] = '{8'd5, 8'd6, 8'd7};
  localparam int P0 = F(T, 1);
  localparam int P1 = G(B, T);
  localparam int P2 = H(T);
  localparam int P3 = pk::PF(T);
  localparam int P4 = F('{4, 5, 6}, 2);
  int v;
  assign v = F(T, 3);
  assign o = P0 + P1 + P2 + P3 + P4 + v;
endmodule
module top(output int o0, output int o1);
  ch c0(.o(o0));
  ch #(.T('{7, 8, 9})) c1(.o(o1));
endmodule
