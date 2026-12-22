package p;
  parameter int PW = 3;
  int pv;
  function automatic int pf();
    return 1;
  endfunction
  typedef enum logic [1:0] {E0, E1} e_t;
  typedef logic [3:0] nib_t;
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
endpackage
interface ifc;
  import p::der;
  logic s;
  function automatic int f();
    import p::*;
    return 1;
  endfunction
endinterface
module top;
  ifc u();
endmodule
