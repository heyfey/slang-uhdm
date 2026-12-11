module top(output logic o, output logic [3:0] p);
  typedef struct packed { logic [3:0] f; logic g; } s_t;
  s_t arr [4];
  logic [3:0] plain [4];
  always_comb begin
    o = arr.or() with (item.f[0] & item.index[0]);
    p = plain.xor() with (item.index[1] ? item : 4'h0);
  end
endmodule
