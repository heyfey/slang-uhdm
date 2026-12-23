// signed ranged package localparam with a size cast of a negative value
package q;
  localparam signed [11:0] NEG = 12'(-5);
endpackage
module dut (input logic signed [11:0] a, output logic y);
  assign y = a < q::NEG;
endmodule
