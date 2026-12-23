// § hierBaseKeepsOwnFormal788, § hierCallArgProviderDef788 (residue)
// generate axis: the import inside a generate block.  Past stage one the walk
// is equal with both laws (base: depth at the call); stage one still fails on
// the block import's typedef listing (import_typespec, pass 787's cause).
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
  if (1) begin : g
    import b::*;
  end
endmodule
