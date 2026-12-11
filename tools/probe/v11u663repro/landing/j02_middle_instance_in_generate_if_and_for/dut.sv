package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
  parameter s_t SR = '{b: 4'h1, a: 4'h2};
endpackage
module ch #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module mid #(parameter bit [7:0] MV = 8'h11)(output logic [7:0] q, output logic [7:0] r [3]);
  if (1) begin : g
    ch #(.RV(MV)) c (.q(q));
  end
  for (genvar i = 0; i < 3; i++) begin : l
    ch #(.RV(MV)) c (.q(r[i]));
  end
endmodule
module top(output logic [7:0] o [2], output logic [7:0] r [3], output logic [7:0] s [3]);
  mid #(.MV(pk::SV)) m0 (.q(o[0]), .r(r));
  mid m1 (.q(o[1]), .r(s));
endmodule
