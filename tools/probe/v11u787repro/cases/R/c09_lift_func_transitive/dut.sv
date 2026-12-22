package p;
  parameter int PW = 3;
  int pv;
  function automatic int pf();
    return 1;
  endfunction
  typedef enum logic [1:0] {E0, E1} e_t;
  class base_c;
    int b;
  endclass
  typedef base_c base_t;
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
  typedef cfg#(int) cfg_int;
  typedef cfg#(string) cfg_str;
  class der extends base_c;
    int d;
  endclass
  typedef der der_t;
  class lone;
    int l;
  endclass
endpackage
package q;
  import p::*;
  class qc;
    int z;
  endclass
  typedef qc qc_t;
endpackage
module m;
  import p::der;
  logic s;
  function automatic int f();
    import q::*;
    return 1;
  endfunction
endmodule
