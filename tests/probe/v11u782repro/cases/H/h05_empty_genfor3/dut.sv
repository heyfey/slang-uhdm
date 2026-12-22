// § phantomHdrListImportTs782 (`#()`; three instances in a generate-for share the one dropped copy)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
module dm import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 3;
  assign r = a[W +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    dm u (.a(a), .r(r[i]));
  end
endmodule
