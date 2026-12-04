// control of pi06_param_dep: the import inside the module
package p;
  parameter int W = 4;
  logic [W-1:0] x;
endpackage

module top; import p::*; endmodule
