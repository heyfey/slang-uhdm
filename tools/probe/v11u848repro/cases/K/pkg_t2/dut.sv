// v848 grid K (kinds x texts parseName still threw on): kind pkg, escaped name \\
package p;
  localparam int \\ = 1;
endpackage
module top(input logic i, output logic o);
  assign o = i & p::\\ [0];
endmodule
