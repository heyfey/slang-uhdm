module top #(parameter int W = 2) (input logic [2:0] v, output logic [5:0] o);
  typedef struct packed { logic [1:0] x; logic y; } s_t;
  if (W > 1) begin : g
    s_t [1:0] a;
    assign a = {v, ~v};
    assign o = a;
  end
endmodule
