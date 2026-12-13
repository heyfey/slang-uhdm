package pk;
  typedef logic [3:0] v_t;
  typedef logic [7:0] b_t;
  function automatic v_t lo(int unsigned n);
    automatic v_t r;
    r = '0;
    for (int unsigned i = 0; i < 4; i++) r[i] = (i < n);
    return r;
  endfunction
  function automatic b_t both(int unsigned n, int unsigned m);
    automatic b_t r;
    automatic v_t h;
    h = lo(m);
    r = '0;
    for (int unsigned i = 0; i < 4; i++) begin
      r[i] = (i < n);
      r[i+4] = h[i];
    end
    return r;
  endfunction
endpackage
module leaf #(parameter pk::b_t P = pk::both(1, 2)) (output logic [7:0] o, output logic [7:0] q);
  assign o = P;
  assign q = ~P;
endmodule
module mid #(parameter pk::b_t P = pk::both(2, 3)) (output logic [7:0] o, output logic [7:0] q);
  leaf #(.P(P)) l (.o(o), .q(q));
endmodule
module top (output logic [7:0] o0, o1, o2, q0, q1, q2, output logic [3:0] v);
  localparam pk::v_t A = pk::lo(3);
  localparam pk::b_t B = pk::both(4, 1);
  assign v = A;
  leaf l0 (.o(o0), .q(q0));
  mid m0 (.o(o1), .q(q1));
  mid #(.P(B)) m1 (.o(o2), .q(q2));
endmodule
