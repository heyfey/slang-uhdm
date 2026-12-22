// § hierCallArgProviderDef788
// golden binds the call argument `s` to the base's formal `str`; in b's copy
// it is a's `str`; the operand of `s + 1` stays b's own `s`
package up;
  function automatic string h(string str, int s);
    return str.substr(s, s + 1);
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
