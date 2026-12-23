// § hierBaseKeepsOwnFormal788
// a package function passing a dotted read of its formal on: `return f(w.len())`, reached through a provider
package p;
  function int f(int a); $display(a); return a; endfunction
  function int g(string w); return f(w.len()); endfunction
endpackage
package q;
  import p::*;
endpackage
package s;
  import q::*;
endpackage
module top;
  import s::*;
endmodule
