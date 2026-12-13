module gc #(parameter int unsigned W = 1, parameter type idx_t = logic [W-1:0]) (input logic [3:0] x, output logic [3:0] y);
  typedef struct packed { idx_t idx; logic s; } s_t;
  s_t v;
  idx_t q;
  assign v = x;
  assign y = v;
  assign q = x[1];
endmodule
module dut (input logic [3:0] x, output logic [3:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    gc #(.idx_t(logic [1:0])) u (.x, .y(y[i]));
  end
endmodule
