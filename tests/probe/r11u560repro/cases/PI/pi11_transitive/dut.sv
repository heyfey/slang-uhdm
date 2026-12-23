// a package imported by a package that the file imports
package h;
  int hv;
  logic [3:0] hl;
endpackage
package a;
  import h::*;
  int av;
endpackage
import a::*;
module top; endmodule
