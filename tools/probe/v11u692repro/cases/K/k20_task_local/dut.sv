class sh; int v; endclass
class ty;
  typedef sh s_t;
endclass
class po;
  typedef ty::s_t a_t;
  function a_t mk(a_t q); a_t l; l = q; return l; endfunction
endclass
module top; po h; initial begin po::a_t z; z = h.mk(null); end endmodule
