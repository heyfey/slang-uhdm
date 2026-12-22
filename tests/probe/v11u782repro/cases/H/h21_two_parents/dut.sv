// § phantomHdrListImportTs782 (one definition instantiated under two parents: one dropped copy)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
module dm import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 3;
  assign r = a[W +: 2];
endmodule
module pa (input logic [7:0] a, output logic [1:0] r);
  dm u (.a(a), .r(r));
endmodule
module pb (input logic [7:0] a, output logic [1:0] r);
  dm u (.a(a), .r(r));
endmodule
module top(input logic [7:0] a, output logic [1:0] r, output logic [1:0] s);
  pa x (.a(a), .r(r));
  pb y (.a(a), .r(s));
endmodule
