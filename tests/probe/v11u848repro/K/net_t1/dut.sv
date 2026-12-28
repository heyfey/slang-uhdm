// v848 grid K (kinds x texts parseName still threw on): kind net, escaped name \a[\b]
module top(input logic i, output logic o);
  wire \a[\b] ;
  assign \a[\b] = i;
  assign o = \a[\b] ;
endmodule
