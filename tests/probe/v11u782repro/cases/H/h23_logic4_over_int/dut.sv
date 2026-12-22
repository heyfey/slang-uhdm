// § phantomHdrListImportTs782 (the shadowing localparam has another type: logic [3:0] over the package's int)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
module dm import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam logic [3:0] W = 4'd3;
  assign r = a[W +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  dm u (.a(a), .r(r));
endmodule
