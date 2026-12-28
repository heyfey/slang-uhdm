// v848 grid K (kinds x texts parseName still threw on): kind pkg, escaped name \a[\b]
package p;
  localparam int \a[\b] = 1;
endpackage
module top(input logic i, output logic o);
  assign o = i & p::\a[\b] [0];
endmodule
