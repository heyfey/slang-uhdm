class uc; int k; endclass
typedef uc ua1;
typedef uc ua2;
package q;
  class qq #(type T = int); T v[$]; function T get(int i); return v[i]; endfunction endclass
  class c;
    extern function int f(bit [31:0] a);
  endclass
  function int c::f(bit [31:0] a);
    qq#(int) rq;
    bit [31:0] crc1;
    int r;
    crc1 = a;
    for (int i = 0; i < 2; i++) r = rq.get(i);
    r = crc1[3:0];
    return r;
  endfunction
endpackage
package r;
  import q::*;
  class d extends c; endclass
endpackage
module top;
  ua1 o1;
  ua2 o2;
endmodule
