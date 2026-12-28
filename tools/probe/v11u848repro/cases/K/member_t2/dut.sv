// v848 grid K (kinds x texts parseName still threw on): kind member, escaped name \\
module top(input logic i, output logic o);
  typedef struct packed { logic \\ ; logic b; } s_t;
  s_t v;
  assign v.\\ = i;
  assign v.b = i;
  assign o = v.\\ ;
endmodule
