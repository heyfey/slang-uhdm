typedef struct packed { logic [15:0] f; logic [15:0] h; } s_t;
module sub #(parameter int P = 0) (input logic [3:0] x, input logic [3:0] z, output logic [3:0] y);
  assign y = x ^ z;
endmodule
module top  (input s_t a_i, output logic [3:0] o [2]);
  
  for (genvar g = 0; g < 2; g++) begin : gg
    sub u(.x(a_i.f[g+1 +: 4]), .z(4'd0), .y(o[g]));
  end
endmodule
