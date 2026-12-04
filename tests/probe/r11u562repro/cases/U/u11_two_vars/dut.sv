// § unitImpPkgVarTsNoInst560 (pass 560's law, on the shapes of grid U of r11u562repro)
// two package variables, one written
package p;
  int v;
  int w;
endpackage
import p::*;
module top;
  initial w = 1;
endmodule
