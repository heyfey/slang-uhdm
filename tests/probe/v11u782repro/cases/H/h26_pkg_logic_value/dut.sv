// § phantomHdrListImportTs782 (the package parameter is a logic [3:0] binary constant, the shadow an int)
package pk;
  localparam logic [3:0] W = 4'b0010;
endpackage
module dm import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 3;
  assign r = a[W +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  dm u (.a(a), .r(r));
endmodule
