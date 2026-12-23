`define TG(Q) Q``.value[1]
module top(output logic y);
  typedef struct packed { logic [3:0] value; } s_t;
  s_t a [2];
  assign a[0] = 4'h5;
  assign a[1] = 4'h3;
  assign y = `TG(a[0]) ^ `TG(a[1]);
endmodule
