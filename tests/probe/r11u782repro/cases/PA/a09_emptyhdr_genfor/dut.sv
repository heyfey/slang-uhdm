// § phantomHdrListImportTs782 (three generate-for instances share the definition's one import copy)
package p;
  localparam int K = 2;
endpackage
module m import p::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int K = 2;
  assign r = a[K +: 2];
endmodule
module top(input logic [7:0] a, output logic [5:0] r);
  for (genvar i = 0; i < 3; i++) begin : g
    m u (.a(a), .r(r[2*i +: 2]));
  end
endmodule
