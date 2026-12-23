package p;
  int pv;
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
  typedef cfg#(int) cfg_int;
  typedef cfg#(string) cfg_str;
  typedef enum logic [1:0] {L0, L1} lv_e;
  typedef logic [3:0] nib_t;
  class other;
    int k;
  endclass
  typedef other other_t;
endpackage
package q;
  typedef logic [7:0] byte_t;
  typedef logic [1:0] two_t;
endpackage
interface ifc;
  import q::*;
  import p::nib_t;
  nib_t s;
endinterface
module hdl_top;
  ifc u_i();
endmodule
