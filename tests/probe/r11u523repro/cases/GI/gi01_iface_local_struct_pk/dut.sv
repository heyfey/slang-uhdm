interface fi #(parameter int CH = 2);
  typedef struct packed { logic h; logic t; logic [5:0] d; } f_t;
  logic [CH-1:0] valid;
  f_t [CH-1:0] flit;
endinterface
module top(input logic [1:0] v, input logic [15:0] f, output logic t0, output logic [5:0] d1);
  fi u();
  assign u.valid = v;
  assign u.flit = f;
  assign t0 = u.flit[0].t;
  assign d1 = u.flit[1].d;
endmodule
