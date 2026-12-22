// § phantomHdrListImportTs782 (two definitions shadow the same imported name: one dropped copy each)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
module dm import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 3;
  assign r = a[W +: 2];
endmodule
module dn import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 4;
  assign r = a[W +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r, output logic [1:0] s);
  dm u (.a(a), .r(r));
  dn v (.a(a), .r(s));
endmodule
