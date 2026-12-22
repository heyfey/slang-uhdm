// § hierBaseKeepsOwnFormal788
// positions: an if condition and a for-loop bound over the formal
package up;
  function automatic int h(input string s);
    int n;
    n = 0;
    if (s.len() > 1) n = 1;
    for (int i = 0; i < s.len(); i++) n = n + i;
    return n;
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
