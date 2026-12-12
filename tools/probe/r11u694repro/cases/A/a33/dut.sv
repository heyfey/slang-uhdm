typedef struct packed { logic a; logic [3:0] b; } s_t;
module sub #(parameter s_t Q [2] = '{'{a: 1'b1, b: 4'd3}, '{a: 1'b0, b: 4'd2}}) (input logic i, output logic o);
  assign o = Q[i].a;
endmodule
module dut (input logic i, output logic [1:0] o);
  sub #(.Q('{'{a: 1'b0, b: 4'd1}, '{a: 1'b1, b: 4'd0}})) u0 (.i(i), .o(o[0]));
  sub u1 (.i(i), .o(o[1]));
endmodule
