typedef struct packed { logic [3:0] f; } in_t;
typedef struct packed { in_t s; logic v; } out_t;
module dut(input logic [1:0] w, output out_t [1:0] c);
  always_comb begin
    c = '0;
    c[1].s.f[1:0] = w;
  end
endmodule
