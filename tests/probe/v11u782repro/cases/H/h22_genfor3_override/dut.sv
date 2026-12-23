// § phantomHdrListImportTs782 (a generate-for of three, the port parameter overridden by the genvar)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
module dm import pk::*; #(parameter int D = 0) (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 3;
  assign r = a[W +: 2] ^ a[D +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    dm #(.D(i)) u (.a(a), .r(r[i]));
  end
endmodule
