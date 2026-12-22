// § phantomHdrListImportTs782 (residue: an interface and a module both `#()` and shadowing; first divergence the base's ref_typespec of d)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
interface bi import pk::*; #() (input logic c);
  localparam int W = 3;
  logic [W:0] d;
endinterface
module dm import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 3;
  assign r = a[W +: 2];
endmodule
module top(input logic c, input logic [7:0] a, output logic [1:0] r);
  bi b0 (.c(c));
  bi b1 (.c(c));
  dm u (.a(a), .r(r));
endmodule
