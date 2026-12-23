package p;
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
  typedef cfg#(string) z_str;
  typedef cfg#(int) a_int;
endpackage
module hdl_top;
  import p::cfg;
  initial cfg#(int)::set(1);
endmodule
