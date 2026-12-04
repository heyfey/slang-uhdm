typedef struct packed { logic v; } s_t;
module dut (input s_t [1:0][1:0] a [2], output logic o);
  assign o = a[0][0][1].v;
endmodule
