// § hierBaseKeepsOwnFormal788
// positions: the dotted read as the argument of another call
package up;
  function automatic int g(int x);
    return x + 1;
  endfunction
  function automatic int h(input string s);
    return g(s.len());
  endfunction
endpackage
package a;
  import up::*;
endpackage
package b;
  import a::*;
endpackage
module top;
  import b::*;
endmodule
