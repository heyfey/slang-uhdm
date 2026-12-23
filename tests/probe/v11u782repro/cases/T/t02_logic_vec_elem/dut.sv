// § cloneBuiltinTsWrittenKeyword782v (pair side: the element is written `logic [1:0]`, a built-in keyword at the typespec's position: copied per reference at the home's top view, equal; t01 names the typedef instead and abstains)
package u;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  function automatic int f(int n);
    logic [1:0] acc[3];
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
