package base;
  class bc;
    int b;
  endclass
  typedef bc bc_t;
endpackage
package p;
  import base::*;
  class cfg extends bc;
    int c;
  endclass
  typedef cfg cfg_t;
  class other;
    int k;
  endclass
  typedef other other_t;
endpackage
module hdl_top;
  initial begin
    import p::cfg;
    cfg c;
    c = new;
  end
endmodule
