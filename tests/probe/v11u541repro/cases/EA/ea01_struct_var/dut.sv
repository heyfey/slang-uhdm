module dut (input logic [11:0] x, output logic [11:0] o);
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  s_t [1:0] v [2];
  always_comb begin
    v[0] = x[5:0];
    v[1] = x[11:6];
  end
  assign o = {v[1], v[0]};
endmodule
