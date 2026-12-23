module top(input logic [7:0] a, output logic [7:0] o);
  typedef enum logic [7:0] {EA = 8'd1, EB = 8'd2} e_t;
  typedef struct packed { e_t x; } s_t;
  localparam s_t PS = '{x: EA};
  if (1) begin : g
    assign o = (PS.x == EA) ? 8'd3 : 8'd4;
  end
endmodule
