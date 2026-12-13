package pk;
  function automatic logic [3:0] f(int unsigned n);
    automatic logic [3:0] r;
    r = 0;
    for (int unsigned i = 0; i < 4; i++) r[i] = (i < n);
    return r;
  endfunction
endpackage
module gc #(parameter logic [3:0] X = '0) (output logic [3:0] o);
  assign o = X;
endmodule
module ch #(parameter logic [3:0] P = '0, parameter logic [3:0] Q = P) (output logic [3:0] o, output logic [3:0] g);
  assign o = Q;
  gc #(.X(Q)) u (.o(g));
endmodule
module top (output logic [3:0] o0, o1, o2, o3, g0, g1, g2, g3);
  localparam logic [3:0] X = pk::f(3);
  localparam logic [3:0] Y = X;
  localparam logic [3:0] Z = Y;
  localparam logic [3:0] W = pk::f(1);
  ch #(.P(Z)) c0 (.o(o0), .g(g0));
  ch #(.P(X)) c1 (.o(o1), .g(g1));
  ch #(.P(4'b0101)) c2 (.o(o2), .g(g2));
  ch #(.P(W), .Q(X)) c3 (.o(o3), .g(g3));
endmodule
