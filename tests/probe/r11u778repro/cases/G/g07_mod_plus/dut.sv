module top(input logic [7:0] a, output logic [7:0] o);
  typedef struct packed { logic [7:0] x; } s_t;
  localparam s_t PS = '{x: 8'd1};
    assign o = PS.x + 8'd1;
endmodule
