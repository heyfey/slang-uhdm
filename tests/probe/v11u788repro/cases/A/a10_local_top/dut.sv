// § hierBaseKeepsOwnFormal788
// pair of a00: `s` declared as a body LOCAL at the top, not as a formal
package up;
  function automatic int h();
    string s;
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
module top;
  import b::*;
endmodule
