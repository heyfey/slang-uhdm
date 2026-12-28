// v848 grid K (kinds x texts parseName still threw on): kind enum, escaped name \\
module top(input logic i, output logic o);
  typedef enum logic { \\ , B } e_t;
  e_t v;
  assign v = i ? \\ : B;
  assign o = (v == \\ );
endmodule
