// a signed size cast inside a ranged package parameter
package q;
  localparam [7:0] SC = 8'(signed'(4'hf));
endpackage
module dut (input logic [7:0] a, output logic y);
  assign y = a == q::SC;
endmodule
