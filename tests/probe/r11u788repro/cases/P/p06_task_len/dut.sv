// § hierBaseKeepsOwnFormal788
// a task: the base of `s.len()` binds b's own `s`
package up;
  task automatic h(string s, output int n);
    n = s.len();
  endtask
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
