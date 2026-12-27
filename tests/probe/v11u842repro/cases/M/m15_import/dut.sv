`define IMP import pb::*;
package pa; localparam int A = 1; endpackage
package pb; localparam int B = 2; endpackage
package pc; localparam int C = 3; endpackage
module top(output logic [7:0] o);
  import pa::*;
  `IMP
  import pc::*;
  assign o = 8'(A + B + C);
endmodule
