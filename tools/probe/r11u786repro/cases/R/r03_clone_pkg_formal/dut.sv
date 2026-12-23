// pass 786 grid R: an importer's copy of a package function `return f(w);`
package p;
  function int f(int a); $display(a); return a; endfunction
endpackage
package q;
  import p::*;
  function int g(int w); return f(w); endfunction
endpackage
package s;
  import q::*;
  function int h(); return g(2); endfunction
endpackage
module top;
  import s::*;
  initial $display(h());
endmodule
