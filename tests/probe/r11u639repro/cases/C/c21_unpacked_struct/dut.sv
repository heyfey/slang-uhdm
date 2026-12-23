typedef struct { logic [3:0] a; logic [3:0] b; } u_t;
module dut (output logic [3:0] o);
  u_t v;
  always_comb begin
    v = u_t'{a: 4'd1, b: 4'd2};
    o = v.a;
  end
endmodule
