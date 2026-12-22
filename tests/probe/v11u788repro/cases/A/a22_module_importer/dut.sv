// § hierBaseKeepsOwnFormal788
// pair of a00: the second-level importer is a MODULE, not a package
package up;
  function automatic int h(input string s);
    s = "ab";
    return s.len();
  endfunction
endpackage
package a;
  import up::*;
endpackage
module top;
  import a::*;
endmodule
