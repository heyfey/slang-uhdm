// § hierCallArgProviderDef788
// a for-loop variable as both arguments: `path.substr(i, i)` (pass 777's landing cell, reduced)
package up;
  function automatic int h(string path);
    int n = 0;
    for (int i = 0; i < path.len(); i++) begin
      if (path.substr(i, i) == "/") n++;
    end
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
