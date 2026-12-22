// § cloneBuiltinTsInstHomeTop782 (abstains: an out-of-body class method's string local already reads the home's top view)
package p;
  class c;
    extern function void m;
  endclass
  function void c::m;
    string s;
    s = "a";
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
