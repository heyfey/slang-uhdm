// § phantomHdrListImportTs782 (bit [2:0] with an unsized based literal over the package's int)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
module dm import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam bit [2:0] W = 'h3;
  assign r = a[W +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  dm u (.a(a), .r(r));
endmodule
