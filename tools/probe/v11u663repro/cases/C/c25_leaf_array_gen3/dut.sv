package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
endpackage
module ch #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module mid #(parameter bit [7:0] MV = 8'h11)(output logic [15:0] q [3]);
  for (genvar g = 0; g < 3; g++) begin : gg
    ch #(.RV(MV)) c [1:0] (.q(q[g]));
  end
endmodule
module top(output logic [15:0] o [3]);
  mid #(.MV(pk::SV)) m0 (.q(o));
endmodule
