// the file imports the home package; another package imports it too
package h;
  int hv;
endpackage
package a;
  import h::*;
  int av;
endpackage
import h::*;
module top; endmodule
