// § unitImpPkgVarTsNoInst560 (pass 560's law, on the shapes of grid U of r11u562repro)
// with a specialized parameterized class
package p;
  int v;
endpackage
import p::*;
class C #(type T = int);
  T m;
endclass
module top;
  C #(byte) h;
endmodule
