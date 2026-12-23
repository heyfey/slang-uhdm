module top(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  logic [3:0] r;
  initial fork
    begin
      e_t [1:0] v;
      v = i;
      r = v;
    end
  join
  assign o = r;
endmodule
