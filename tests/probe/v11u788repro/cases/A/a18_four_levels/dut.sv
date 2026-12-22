// § hierBaseKeepsOwnFormal788
// four import levels: up <- a <- b <- c <- d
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
package c;
  import b::*;
endpackage
package d;
  import c::*;
endpackage
module top;
  import d::*;
endmodule
