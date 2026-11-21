package cr;
  typedef struct packed { int unsigned n; logic [7:0] v; } r_t;
  localparam r_t RC = '{n: 4, v: 8'h11};
endpackage
module top(output logic [7:0] y [cr::RC.n], output int z);
  for (genvar i = 0; i < cr::RC.n; i++) begin : g
    assign y[i] = cr::RC.v;
  end
  assign z = cr::RC.n;
endmodule
