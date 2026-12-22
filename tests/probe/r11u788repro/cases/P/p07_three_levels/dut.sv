// § hierBaseKeepsOwnFormal788
// three import levels: b and c both reach up through a provider
package up;
  function automatic int h(string s);
    return s.len();
  endfunction
endpackage
package a;
  import up::*;
endpackage
package b;
  import a::*;
endpackage
package c;
  import b::*;
endpackage
module top;
  import c::*;
endmodule
