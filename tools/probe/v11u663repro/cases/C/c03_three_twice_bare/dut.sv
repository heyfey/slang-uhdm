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
module mt #(parameter bit [7:0] TV = 8'h01)(output logic [7:0] q);
  md #(.XV(TV)) n (.q(q));
endmodule
module dut import pk::*; (output logic [7:0] o, output logic [7:0] p);
  mt #(.TV(SV)) t0 (.q(o));
  mt #(.TV(SV)) t1 (.q(p));
endmodule
