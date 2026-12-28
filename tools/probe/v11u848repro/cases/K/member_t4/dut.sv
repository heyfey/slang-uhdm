// v848 grid K (kinds x texts parseName still threw on): kind member, escaped name \a#(=)
module top(input logic i, output logic o);
  typedef struct packed { logic \a#(=) ; logic b; } s_t;
  s_t v;
  assign v.\a#(=) = i;
  assign v.b = i;
  assign o = v.\a#(=) ;
endmodule
