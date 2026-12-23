// v11u502 VA: a static paren-less class method with dynamic and associative locals.
package p;
  class C;
    static function int s;
      int d [];
      bit [3:0] aa [string];
      d = new[2]; aa["x"] = 1;
      return d.size() + aa.num();
    endfunction
  endclass
endpackage
module top;
  import p::*;
  int r;
  initial r = C::s();
endmodule
