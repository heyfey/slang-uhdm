package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word;
endpackage
module sub(input logic [4:0] x, output logic [4:0] y);
  assign y = x;
endmodule
module top(output logic [4:0] o);
  import p::word;
  sub u(.x(word), .y(o));
endmodule
