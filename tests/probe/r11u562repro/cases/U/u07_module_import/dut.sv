// § unitImpPkgVarTsNoInst560 (pass 560's law, on the shapes of grid U of r11u562repro)
// control: a module-level import keeps the instance
package p;
  int v;
endpackage
module top;
  import p::*;
endmodule
