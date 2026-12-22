// § phantomHdrListImportTs782 (residue: a real value shadowed; first divergence the base's package real constant)
package pk;
  localparam real W = 1.5;
endpackage
module dm import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam real W = 2.5;
  initial $display(W);
  assign r = a[1:0];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  dm u (.a(a), .r(r));
endmodule
