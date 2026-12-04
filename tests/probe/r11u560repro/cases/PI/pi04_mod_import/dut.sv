// control: the import is inside the module, not at file scope
package p;
  int v;
endpackage
module top; import p::*; endmodule
