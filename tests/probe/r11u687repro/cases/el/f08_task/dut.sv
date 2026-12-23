module top(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  task automatic t(input logic [1:0] x, output logic [3:0] y);
    e_t [1:0] v;
    v = x;
    y = v;
  endtask
  always_comb t(i, o);
endmodule
