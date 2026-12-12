interface fi #(parameter int CH = 2);
  typedef struct packed { logic [3:0] d; logic e; } flit_t;
  typedef union packed { logic [4:0] w; flit_t f; } u_t;
  u_t [CH-1:0] un;
endinterface
module leaf (fi r, output logic y);
  assign y = r.un[0].w[0];
endmodule
module top (output logic y);
  fi #(.CH(1)) r1 ();
  leaf l0 (.r(r1), .y(y));
endmodule
