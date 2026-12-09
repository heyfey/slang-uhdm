module dut (input logic s, output logic [63:0] o);
  typedef struct packed { logic [63:0] x; logic [63:0] y; } q_t;
  if (1) begin : gb
    localparam q_t P = '{x: 64'(18446744073709551615), y: 64'(2)};
    assign o = s ? P.x : P.y;
  end
endmodule
