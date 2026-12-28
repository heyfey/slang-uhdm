// v848 grid K (kinds x texts parseName still threw on): kind pkg, escaped name \a#(=)
package p;
  localparam int \a#(=) = 1;
endpackage
module top(input logic i, output logic o);
  assign o = i & p::\a#(=) [0];
endmodule
