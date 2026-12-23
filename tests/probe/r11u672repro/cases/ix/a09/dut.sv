module dut(input logic [3:0] arr [4], output logic [3:0] x);
  typedef struct packed { logic [3:0] f; } s_t;
  s_t s;
  always_comb begin
    s.f = arr[0];
    x = s.f[1:0] ? arr[1] : 4'h0;
  end
endmodule
