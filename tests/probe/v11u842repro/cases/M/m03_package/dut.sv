`define LD localparam int X = 1; localparam int I = 2;
package pk;
  localparam int J0 = 0;
  `LD
  localparam int J = 3;
endpackage
module top(output logic [7:0] o);
  assign o = 8'(pk::J0 + pk::X + pk::I + pk::J);
endmodule
