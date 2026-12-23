// § hierBaseKeepsOwnFormal788
// a formal and a local of the same type as bases in one expression
package up;
  function automatic int h(input string s);
    string l;
    l = "xyz";
    return s.len() + l.len();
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
