class sh; int v; endclass
class ty;
  typedef sh s_t;
endclass
class po;
  typedef ty::s_t a_t;
  a_t m;
endclass
module top #(parameter int P = 1);
  if (P == 1) begin : g
    po h;
    po::a_t x;
  end
endmodule
