package p;
  class sh; int v; endclass
  class ty;
    typedef sh s_t;
  endclass
  class po;
    typedef ty::s_t a_t;
    a_t m;
  endclass
endpackage
module leaf; import p::*; po h; endmodule
module top; for (genvar i = 0; i < 3; i++) begin : g leaf u(); end endmodule
