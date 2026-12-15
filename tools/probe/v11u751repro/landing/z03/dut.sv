package rt;
  class holder;
    typedef int it;
    typedef logic [3:0] nt;
    typedef holder self_t;
  endclass
  holder::it pv_int;
  holder::nt pv_vec;
  holder::self_t pv_obj;
  holder::it pv_arr [2];
  int plain;
endpackage
package user;
  import rt::*;
  class c;
    function int f();
      return pv_int + plain + pv_vec + pv_arr[0];
    endfunction
  endclass
  class d;
    function int g();
      return plain;
    endfunction
  endclass
endpackage
module top ();
  import user::*;
  c o;
  d p;
endmodule
