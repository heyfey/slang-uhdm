// § hierBaseKeepsOwnFormal788
// the third-level importer is a PROGRAM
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
program pg;
  import b::*;
endprogram
module top;
  pg p();
endmodule
