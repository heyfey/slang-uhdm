package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
  parameter s_t SP = '{4'h3, 4'hC};
  parameter s_t SR = '{a: {2{2'b01}}, b: 4'hC};
endpackage
module lf #(parameter bit [7:0] LV = '0)(output logic [7:0] q);
  assign q = LV;
endmodule
module md #(parameter bit [7:0] XV = 8'h5A)(output logic [7:0] q);
  lf #(.LV(XV)) i (.q(q));
endmodule
module dut(output logic [7:0] o);
  for (genvar j = 0; j < 3; j++) begin : gg
    md #(.XV(pk::SV)) m (.q());
  end
  assign o = '0;
endmodule
