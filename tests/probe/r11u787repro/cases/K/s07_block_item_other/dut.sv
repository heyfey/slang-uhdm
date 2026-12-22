package p;
  int pv;
  parameter int PP = 3;
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
  typedef cfg#(int) cfg_int;
  typedef cfg#(string) cfg_str;
  class other;
    int k;
  endclass
  typedef other other_t;
endpackage
module hdl_top;
  initial begin
    import p::other;
    other o;
    o = new;
  end
endmodule
module hvl_top;
  import p::*;
  cfg_int ci;
  other_t ot;
  initial pv = PP;
endmodule
