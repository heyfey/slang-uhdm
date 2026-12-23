package p;
  int pv;
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
  typedef cfg#(int) cfg_int;
  typedef cfg#(string) a_str;
  class other;
    int k;
  endclass
  typedef other other_t;
  class third;
    int j;
  endclass
endpackage
package q;
  import p::*;
  class qc;
    int z;
  endclass
  typedef qc qc_t;
endpackage
module m1;
  import p::cfg, p::other;
  initial cfg#(int)::set(1);
endmodule
module m2;
  import q::qc;
  function automatic int f();
    import p::third;
    third t = new;
    return t.j;
  endfunction
  qc c = new;
endmodule
module m3;
  import p::cfg;
  if (1) begin : g
    import p::*;
    other_t o = new;
  end
endmodule
module m4;
  import q::*;
  import p::other;
  m1 u1();
  m2 u2();
  m3 u3();
endmodule
