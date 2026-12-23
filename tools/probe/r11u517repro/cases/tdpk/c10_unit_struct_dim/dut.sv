parameter int UN = 3;
typedef struct packed { logic a; } ue_t;
typedef ue_t [UN-1:0] ud_t;
module top (output logic [7:0] o);
  ud_t x;
  assign x = '1;
  assign o = 8'(x);
endmodule
