// § hierBaseKeepsOwnFormal788
// `s` declared as a local of a nested begin block
package up;
  function automatic int h();
    begin
      string s;
      s = "ab";
      return s.len();
    end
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
