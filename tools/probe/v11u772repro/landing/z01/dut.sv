package up;
  import "DPI-C" function bit cx(string re, output int exec_ret);
  import "DPI-C" function void cv(input int a, inout int b);
  function automatic bit px(string re, output int o, ref int r);
    o = 1;
    r = 2;
    return 1;
  endfunction
  function int rm(string re);
    int retval;
    int other;
    int seen;
    bit success;
    seen = 3;
    success = cx(re, retval);
    cv(seen, other);
    return retval + other;
  endfunction
  function automatic int rp(string re);
    int q;
    int w;
    if (px(re, q, w)) return q;
    return w;
  endfunction
  function bit im(string e);
    return (rm(.re(e)) == 0);
  endfunction
  function bit ip(string e);
    return (rp(e) == 0) && im(e);
  endfunction
  class holder;
    function int get(string s);
      int loc;
      bit ok;
      ok = cx(s, loc);
      return loc;
    endfunction
  endclass
endpackage
package ap;
  import up::*;
  int k;
endpackage
package bp;
  import ap::*;
  import up::*;
  class user;
    holder h;
    function bit go();
      return im("x");
    endfunction
  endclass
endpackage
module top;
  bp::user u;
  initial begin
    u = new;
    $display(up::ip("a"), ap::k, u.go());
  end
endmodule
