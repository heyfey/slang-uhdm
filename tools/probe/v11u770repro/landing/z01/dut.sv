package p;
  typedef enum {
    IDLE,
    BUSY,
    DONE
  } st_e;
  typedef struct packed {
    logic [3:0] hi;
    logic [3:0] lo;
  } pair_t;
  typedef logic [7:0] byte_t;
  typedef int unsigned cnt_t;
  st_e hist[$];
  pair_t tab[2];
  byte_t mem[string];
  cnt_t cnts[];
  st_e cur;
  byte_t one;
  st_e later [3];
  class base;
    st_e own[$];
    function st_e first();
      return hist[0];
    endfunction
  endclass
endpackage
package q;
  typedef enum {
    LO,
    HI
  } lvl_e;
  lvl_e lv[4];
endpackage
module leaf;
  import q::*;
  lvl_e x;
  initial x = lv[0];
endmodule
module top;
  import p::*;
  base b = new;
  st_e s;
  leaf u();
  initial begin
    s = cur;
    tab[0] = '0;
  end
endmodule
