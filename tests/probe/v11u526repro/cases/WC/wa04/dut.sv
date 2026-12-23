// a package parameter used in a case inside and through a package-scoped reference
package pk;
  localparam int AW = 12;
  localparam MATCH = (AW)'('h0_c??);
  localparam MATCH2 = (AW)'('h00?);
endpackage
module top(input logic [11:0] a, output logic y, output logic z);
  always_comb begin
    y = 1'b0; z = 1'b0;
    case (a) inside
      pk::MATCH: y = 1'b1;
      pk::MATCH2: z = 1'b1;
      default: ;
    endcase
  end
endmodule
