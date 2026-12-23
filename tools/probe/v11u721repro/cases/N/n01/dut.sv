module dut (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  typedef struct packed { pair_t p; logic [1:0] z; } nest_t;
  localparam nest_t [1:0] NST = '{'{p: '{x: 4'd1, y: 4'd2}, z: 2'd3}, '{p: '{x: 4'd4, y: 4'd5}, z: 2'd0}};
  assign y = 4'(NST[i]);
endmodule
