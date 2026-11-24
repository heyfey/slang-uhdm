// cast narrower than the literal (trimmed), z digits, literal width cast
package p;
  localparam A = 4'('b1z?0_10z1);
  localparam B = 6'('bZZ11);
endpackage
module top import p::*; (input logic [5:0] a, output logic y1, y2);
  assign y1 = a[3:0] inside {A};
  assign y2 = a inside {B};
endmodule
