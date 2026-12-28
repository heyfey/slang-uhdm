// v848 grid K (kinds x texts parseName still threw on): kind enum, escaped name \a#(=)
module top(input logic i, output logic o);
  typedef enum logic { \a#(=) , B } e_t;
  e_t v;
  assign v = i ? \a#(=) : B;
  assign o = (v == \a#(=) );
endmodule
