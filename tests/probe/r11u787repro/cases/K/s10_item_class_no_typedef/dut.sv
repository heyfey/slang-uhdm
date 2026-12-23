package p;
  int pv;
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
  class other;
    int k;
  endclass
  typedef other other_t;
endpackage
module hdl_top;
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
endmodule
