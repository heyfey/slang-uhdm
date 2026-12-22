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
    import p::cfg_str;
    cfg_str c;
  end
endmodule
