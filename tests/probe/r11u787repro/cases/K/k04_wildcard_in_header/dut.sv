package p;
  int pv;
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
module hdl_top import p::*; ();
  import p::cfg;
  initial cfg#(int)::set(1);
endmodule
