interface fi #(parameter int CH = 2);
  typedef struct packed { logic [3:0] d; logic e; } flit_t;
  typedef union packed { logic [4:0] w; flit_t f; } u_t;
  flit_t [CH-1:0] flit;
  u_t [CH-1:0][1:0] un;
  logic [CH-1:0] v;
  modport receiver (input flit, un, v);
endinterface
module leaf (fi.receiver r, output logic y);
  assign y = r.flit[0].e ^ r.un[0][1].w[0] ^ r.v[0];
endmodule
module mid (fi r, fi.receiver ra [2], output logic y0, y1, y2);
  leaf l0 (.r(r), .y(y0));
  leaf l1 (.r(ra[0]), .y(y1));
  assign y2 = ra[1].flit[0].d[0];
endmodule
module top (output logic [2:0] a, b);
  fi #(.CH(1)) r1 ();
  fi #(.CH(3)) r3 ();
  fi #(.CH(1)) ra1 [2] ();
  fi ra2 [2] ();
  mid m0 (.r(r1), .ra(ra1), .y0(a[0]), .y1(a[1]), .y2(a[2]));
  mid m1 (.r(r3), .ra(ra2), .y0(b[0]), .y1(b[1]), .y2(b[2]));
endmodule
