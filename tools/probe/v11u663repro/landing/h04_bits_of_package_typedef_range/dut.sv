package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef logic [7:0] t_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
  parameter s_t SP = '{a: {2{2'b01}}, b: 4'hC};
  parameter s_t SQ = '{a: {2'b01, 2'b10}, b: {4{1'b1}}};
endpackage
module top #(parameter bit [$bits(pk::t_t)-1:0] P = 8'hA5)(output logic [7:0] o);
  for (genvar i = 0; i < 8; i++) begin : g
    assign o[i] = P[i];
  end
endmodule
