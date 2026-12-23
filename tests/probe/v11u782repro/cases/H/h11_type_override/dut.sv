// § phantomHdrListImportTs782 (a type-only parameter port list, the type overridden)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
module dm import pk::*; #(parameter type T = logic) (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 3;
  T t;
  assign r = a[W +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  dm #(.T(logic [1:0])) u (.a(a), .r(r));
endmodule
