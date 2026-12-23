typedef struct packed { logic [1:0] a; logic b; } s_t;
typedef enum logic [1:0] {E0, E1, E2} e_t;
interface ifp;
  s_t [1:0] v;
  modport wr (output v);
  modport rd (input v);
endinterface
module drv(ifp.wr i, input logic [2:0] d);
  always_comb begin
    i.v[0] = d;
    i.v[1].a = d[1:0];
    i.v[1].b = 1'b0;
  end
endmodule
module leaf(ifp.rd i, output logic [2:0] y);
  assign y = i.v[1];
endmodule
module mid(ifp.rd i, output logic [2:0] y);
  leaf l (.i(i), .y(y));
endmodule
module top(input logic [2:0] d, output logic [2:0] y);
  ifp u ();
  drv dr (.i(u), .d(d));
  mid m (.i(u), .y(y));
endmodule
