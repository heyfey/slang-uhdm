typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module dut(a, o);
  input s_t a [2];
  output logic [7:0] o;
  assign o = a[0];
endmodule
