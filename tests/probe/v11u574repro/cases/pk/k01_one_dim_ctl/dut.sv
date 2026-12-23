typedef struct packed { logic v; logic [3:0] d; } s_t;
module dut (input s_t [1:0] a, output logic o);
  assign o = a[0].v;
endmodule
