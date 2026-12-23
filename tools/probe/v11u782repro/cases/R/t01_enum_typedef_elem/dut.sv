// § cloneBuiltinTsWrittenKeyword782v (abstention, residue: the element names a typedef enum; the base writes a logic stand-in golden lacks, the law leaves it: the base's bytes; with R11V782_CLONETSKEYWORD_OFF=1 four keys above golden and the base)
package u;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  function automatic int f(int n);
    e_t acc[3];
    acc[0] = E1;
    return int'(acc[0]) + n;
  endfunction
endpackage
package a;
  import u::*;
endpackage
module top;
  import a::*;
endmodule
