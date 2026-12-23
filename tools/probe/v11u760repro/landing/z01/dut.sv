package gp;
  typedef bit [7:0] byte_t;
  class item;
    int id;
  endclass
  class res #(type T = int, int W = 4);
    T val;
    bit [W-1:0] tag;
    function new();
    endfunction
    function T get();
      return val;
    endfunction
  endclass
  typedef res #(byte_t) byte_res_t;
  res #(int) r_int;
  res #(byte_t) r_byte;
  res #(item) r_item;
  res #(byte_t, 8) r_two;
  res #(.T(item)) r_named;
  res r_plain;
  byte_res_t r_td;
endpackage
package up;
  import gp::*;
  class user;
    function int f();
      if (r_int != null) return r_int.get();
      if (r_byte != null) return r_byte.get();
      if (r_two != null) return r_two.tag;
      return 0;
    endfunction
  endclass
endpackage
module top;
  import gp::*;
  class local_user;
    function int g();
      if (r_item != null) return r_item.get().id;
      if (r_td != null) return r_td.get();
      if (r_plain != null) return r_plain.get();
      return 1;
    endfunction
  endclass
  local_user lu;
  up::user u;
  initial begin
    r_int = new;
    lu = new;
    u = new;
    $display("%0d %0d", lu.g(), u.f());
  end
endmodule
