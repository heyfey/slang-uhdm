// § phantomHdrListImportTs782 (residue: an interface with `#()` in a generate-for; the laws move it toward golden, first divergence the base's ref_typespec of d)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
interface bi import pk::*; #() (input logic c);
  localparam int W = 3;
  logic [W:0] d;
endinterface
module top(input logic c);
  for (genvar i = 0; i < 3; i++) begin : g
    bi b (.c(c));
  end
endmodule
