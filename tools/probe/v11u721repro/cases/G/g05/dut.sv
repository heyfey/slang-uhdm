module dut (input logic i, output logic [7:0] y);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } pair_t;
  localparam pair_t [1:0] PKD = '{'{x: 4'd9, y: 4'd10}, '{x: 4'd11, y: 4'd12}};
  for (genvar g = 0; g < 2; g++) begin : G
    assign y[g*4 +: 4] = (g == 1) ? PKD[i].x : 4'd0;
  end
endmodule
