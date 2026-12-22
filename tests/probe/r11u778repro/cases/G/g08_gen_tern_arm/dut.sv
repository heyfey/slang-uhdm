module top(input logic [7:0] a, output logic [7:0] o);
  typedef struct packed { logic [7:0] x; } s_t;
  localparam s_t PS = '{x: 8'd1};
  if (1) begin : g
    assign o = (a == 8'd1) ? PS.x : 8'd4;
  end
endmodule
