// v848 grid K (kinds x texts parseName still threw on): kind enum, escaped name \a[\b]
module top(input logic i, output logic o);
  typedef enum logic { \a[\b] , B } e_t;
  e_t v;
  assign v = i ? \a[\b] : B;
  assign o = (v == \a[\b] );
endmodule
