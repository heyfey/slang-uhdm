module m #(parameter int N = 2) (output logic [7:0] o);
  typedef struct packed { logic a; } e_t;
  typedef e_t [N-1:0] d_t;
  localparam d_t Z = '0;
  assign o = 8'(Z);
endmodule
module top (output logic [7:0] o);
  m #(.N(3)) u (.o(o));
endmodule
