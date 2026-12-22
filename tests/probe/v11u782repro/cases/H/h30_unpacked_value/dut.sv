// § hdrListImportPaLast782 (an unpacked-array value shadowed: the order only, the chain law abstains)
package pk;
  localparam int W [2] = '{1, 2};
endpackage
module dm import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int W [2] = '{2, 3};
  assign r = a[W[0] +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  dm u (.a(a), .r(r));
endmodule
