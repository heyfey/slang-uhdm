interface fi #(parameter int CH = 2);
  typedef struct packed { logic h; logic t; logic [5:0] d; } f_t;
  f_t [CH-1:0] flit;
endinterface
module top(input logic [2:0][15:0] f, output logic t2, output logic [5:0] d0);
  fi u[3]();
  for (genvar i = 0; i < 3; i++) begin : g
    assign u[i].flit = f[i];
  end
  assign t2 = u[2].flit[0].t;
  assign d0 = u[0].flit[1].d;
endmodule
