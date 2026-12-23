// § hdrListImportPaLast782 (residue: a program with `#()`, both laws abstain; base bytes)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
program pg import pk::*; #() (input logic [7:0] a);
  localparam int W = 3;
  initial $display(a[W +: 2]);
endprogram
module top(input logic [7:0] a);
  pg u (.a(a));
endmodule
