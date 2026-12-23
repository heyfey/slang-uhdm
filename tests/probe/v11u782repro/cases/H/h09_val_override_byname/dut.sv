// § phantomHdrListImportTs782 (a value port parameter overridden by name)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
module dm import pk::*; #(parameter int D = 1) (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 3;
  assign r = a[W +: 2] ^ a[D +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  dm #(.D(4)) u (.a(a), .r(r));
endmodule
