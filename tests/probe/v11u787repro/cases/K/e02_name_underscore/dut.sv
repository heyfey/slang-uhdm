package p;
  class c;
    int k;
  endclass
  typedef c ab;
  typedef c a_long;
  class d;
    int j;
  endclass
  typedef d d_t;
endpackage
module m;
  import p::c;
  logic s;
endmodule
