// v848 grid K (kinds x texts parseName still threw on): kind param, escaped name \a[\b]
module top(input logic i, output logic o);
  localparam int \a[\b] = 3;
  assign o = i & (\a[\b] == 3);
endmodule
