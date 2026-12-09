module dut(input logic [1:0] a, output logic [1:0] x);
  typedef struct packed { logic p; logic q; } s_t;
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      automatic s_t t;
      t = '0;
      t.p = a[i];
      x[i] = t.p;
    end
  end
endmodule
