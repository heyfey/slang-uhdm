// § cloneBuiltinTsInstHomeTop782 (abstains: a string local's typespec already reads the home's top view)
package p;
  function automatic int f(int k);
    string s;
    s = "a";
    return k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
