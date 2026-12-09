typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input logic s, output logic [7:0] o);
  assign o = s ? l2_t'{a: 4'd1, b: 4'd2} : l2_t'{a: 4'd3, b: 4'd4};
endmodule
