// v848 grid Q: a struct member whose escaped name starts with a backslash (\\x )
module top(input logic i, output logic o);
  typedef struct packed { logic \\x ; logic b; } s_t;
  s_t v;
  assign v.\\x = i;
  assign v.b = i;
  assign o = v.\\x ;
endmodule
