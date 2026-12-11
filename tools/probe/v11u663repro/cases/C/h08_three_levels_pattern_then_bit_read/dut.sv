package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef logic [7:0] t_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
  parameter s_t SP = '{a: {2{2'b01}}, b: 4'hC};
  parameter s_t SQ = '{a: {2'b01, 2'b10}, b: {4{1'b1}}};
endpackage
module ch #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  for (genvar i = 0; i < 8; i++) begin : g
    assign q[i] = RV[i];
  end
endmodule
module mid #(parameter bit [7:0] MV = 8'h11)(output logic [7:0] q);
  ch #(.RV(MV)) c (.q(q));
endmodule
module top(output logic [7:0] o [2]);
  mid #(.MV(pk::SV)) m0 (.q(o[0]));
  mid m1 (.q(o[1]));
endmodule
