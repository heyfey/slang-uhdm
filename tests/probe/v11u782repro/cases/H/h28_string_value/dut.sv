// § phantomHdrListImportTs782 (a string value shadowed)
package pk;
  localparam string W = "ab";
endpackage
module dm import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam string W = "cd";
  initial $display(W);
  assign r = a[1:0];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  dm u (.a(a), .r(r));
endmodule
