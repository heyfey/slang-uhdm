// v848 grid K (kinds x texts parseName still threw on): kind param, escaped name \a#(=)
module top(input logic i, output logic o);
  localparam int \a#(=) = 3;
  assign o = i & (\a#(=) == 3);
endmodule
