typedef struct packed { logic a; logic [3:0] b; } s_t;
module dut #(parameter s_t Q [2] = '{'{a: 1'b1, b: 4'd3}, '{a: 1'b0, b: 4'd2}}) (input logic i, output logic o);
  assign o = Q[i].a;
endmodule
