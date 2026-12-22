// § hierBaseKeepsOwnFormal788
// the third-level importer is an INTERFACE (b reaches up through a)
package up;
  function automatic int h(input string s);
    s = "ab";
    return s.len();
  endfunction
endpackage
package a;
  import up::*;
endpackage
package b;
  import a::*;
endpackage
interface ifc;
  import b::*;
endinterface
module top;
  ifc u();
endmodule
