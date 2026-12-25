typedef struct packed {
  logic b;
  logic [2:0] c;
} e_t;
typedef struct packed {
  e_t [1:0] a;
} s_t;
module top (input s_t s, output logic o);
  assign o = s.a[ 1 ].b;
endmodule
