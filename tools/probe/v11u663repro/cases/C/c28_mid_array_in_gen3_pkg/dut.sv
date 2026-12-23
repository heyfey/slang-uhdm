package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
endpackage
module ch #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module mid #(parameter bit [7:0] MV = 8'h11)(output logic [7:0] q);
  ch #(.RV(MV)) c (.q(q));
endmodule
module top #(parameter pk::s_t UV = '{a: 4'h3, b: 4'hC})(output logic [15:0] o [3]);
  for (genvar g = 0; g < 3; g++) begin : gg
    mid #(.MV(pk::SV)) m [1:0] (.q(o[g]));
  end
endmodule
