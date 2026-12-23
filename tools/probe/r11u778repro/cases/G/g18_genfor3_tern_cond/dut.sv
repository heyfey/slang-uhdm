module top(input logic [7:0] a, output logic [7:0] o [3]);
  typedef struct packed { logic [7:0] x; } s_t;
  localparam s_t PS = '{x: 8'd1};
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = (PS.x == 8'd1) ? 8'd3 : 8'd4;
  end
endmodule
