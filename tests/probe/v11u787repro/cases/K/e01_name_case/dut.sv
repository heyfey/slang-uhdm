package p;
  class c;
    int k;
  endclass
  typedef c b_t;
  typedef c A_t;
  class d;
    int j;
  endclass
  typedef d d_t;
endpackage
module m;
  import p::c;
  logic s;
endmodule
