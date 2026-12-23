// § hierBaseKeepsOwnFormal788
// the copy is CALLED by the importing module (b's h used; the chain exports)
package up;
  function automatic int h(input string s);
    s = "ab";
    return s.len();
  endfunction
endpackage
package a;
  import up::*;
  export up::h;
endpackage
package b;
  import a::*;
  export a::h;
endpackage
module top;
  import b::*;
  int r;
  initial r = h("xyz");
endmodule
