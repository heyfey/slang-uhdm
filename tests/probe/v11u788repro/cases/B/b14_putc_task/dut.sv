// § hierCallArgProviderDef788
// a task: `str.putc(s, c)` as a statement
package up;
  task automatic t(inout string str, input int s, input byte c);
    str.putc(s, c);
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
