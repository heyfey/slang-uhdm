module dut (input logic i, output logic [3:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  typedef struct packed { pair_t p; logic [1:0] z; } nest_t;
  localparam nest_t [1:0] NST = '{'{p: 8'h12, z: 2'd3}, '{p: 8'h45, z: 2'd0}};
  assign y = 4'(NST[i]);
endmodule
