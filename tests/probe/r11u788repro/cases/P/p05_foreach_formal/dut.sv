// § hierBaseKeepsOwnFormal788
// boundary: a foreach over a formal array (pass 476's foreach half) is unchanged
package up;
  function automatic int h(int s[]);
    int y;
    y = 0;
    foreach (s[i]) y += s[i];
    return y;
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
