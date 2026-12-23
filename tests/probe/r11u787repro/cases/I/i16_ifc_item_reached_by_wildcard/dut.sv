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
  import p::*;
  typedef logic [7:0] byte_t;
  class qc;
    int z;
  endclass
endpackage
interface ifc;
  import p::nib_t;
  import q::*;
  logic s;
endinterface
module hdl_top;
  ifc u_i();
endmodule
