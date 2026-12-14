module dut (input logic i, output logic [3:0] y);
  typedef struct packed { logic [1:0][3:0] v; logic [1:0] z; } nest_t;
  localparam nest_t [1:0] NST = '{'{v: 8'h12, z: 2'd3}, '{v: 8'h45, z: 2'd0}};
  assign y = 4'(NST[i]);
endmodule
