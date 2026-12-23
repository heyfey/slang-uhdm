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
endpackage
interface i1;
  import p::nib_t, p::cfg;
  logic s;
endinterface
interface i2;
  import p::other;
  import q::byte_t;
  logic b;
  modport mp(input b);
endinterface
interface i3;
  import q::*;
  import p::pv;
  logic s;
  task automatic t();
    import p::cfg;
    cfg#(int)::set(2);
  endtask
endinterface
interface i4 #(parameter int W = 2);
  import p::lv_e;
  lv_e e;
endinterface
module top;
  import p::other_t;
  i1 a();
  i2 b();
  i3 c();
  i4 #(.W(3)) d();
  i4 e();
endmodule
