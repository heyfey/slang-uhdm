typedef struct packed { logic a; logic [3:0] b; } s_t;
module dut (input logic i, output logic o);
  localparam s_t Q [2] = '{'{a: 1, b: 'h3}, '{a: '0, default: 4'd2}};
  assign o = Q[i].a;
endmodule
