// § phantomHdrListImportTs782 (an enum-constant value shadowed: the chain over the enum typespec)
package pk;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  localparam e_t W = E1;
endpackage
module dm import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam e_t W = E2;
  assign r = W;
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  dm u (.a(a), .r(r));
endmodule
