// typed logic package localparam with a size cast (control: typed)
package q;
  localparam logic [9:0] TYP = 10'(3);
endpackage
module dut (input logic [9:0] a, output logic y);
  assign y = a == q::TYP;
endmodule
