package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef logic [7:0] t_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
  parameter s_t SP = '{a: {2{2'b01}}, b: 4'hC};
  parameter s_t SQ = '{a: {2'b01, 2'b10}, b: {4{1'b1}}};
endpackage
module ch #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module top(output logic [7:0] o [6]);
  for (genvar k = 0; k < 3; k++) begin : l
    ch #(.RV(pk::SP)) c (.q(o[k]));
  end
  ch #(.RV(pk::SP)) c3 (.q(o[3]));
  ch #(.RV(pk::SQ)) c4 (.q(o[4]));
  ch #(.RV(pk::SV)) c5 (.q(o[5]));
endmodule
