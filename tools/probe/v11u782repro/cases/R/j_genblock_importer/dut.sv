// § cloneBuiltinTsInstHomeTop782 (residue: the importer is imported inside a generate block; the law moves the copy toward golden, first divergence the base's gen_scope)
package p;
  function automatic int f(int k);
    int d[$];
    d.push_back(k);
    return k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  if (1) begin : g
    import q::*;
  end
endmodule
