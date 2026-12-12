module top(input logic [1:0] s, output logic [1:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  localparam e_t V = 2'b01;
  assign o = V;
endmodule
