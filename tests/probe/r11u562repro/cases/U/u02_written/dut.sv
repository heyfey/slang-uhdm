// § unitImpPkgVarTsNoInst560 (pass 560's law, on the shapes of grid U of r11u562repro)
// file-scope import p::*, the variable written by the module
package p;
  int v;
endpackage
import p::*;
module top;
  initial v = 1;
endmodule
