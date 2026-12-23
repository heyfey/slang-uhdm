typedef struct packed { logic a; logic [3:0] b; } s_t;
module dut (input logic i, output logic [2:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    localparam s_t Q [2] = '{'{a: 1'b1, b: 4'd3}, '{a: 1'b0, b: 4'd2}};
    assign o[k] = Q[i].a;
  end
endmodule
