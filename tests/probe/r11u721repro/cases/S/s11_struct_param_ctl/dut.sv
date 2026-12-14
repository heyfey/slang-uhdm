module dut (output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t P = '{x: 4'd9, y: 4'd10};
  logic [3:0] z;
  assign y = z;
endmodule
