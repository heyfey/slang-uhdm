// v848 grid K (kinds x texts parseName still threw on): kind var, escaped name \a[\b]
module top(input logic i, output logic o);
  logic \a[\b] ;
  always_comb \a[\b] = i;
  assign o = \a[\b] ;
endmodule
