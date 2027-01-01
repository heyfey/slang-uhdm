interface intf;
  logic signed [7:0] m [2];
endinterface
module t(intf p, output logic [7:0] y);
  assign y = p.m[0];
endmodule
module top(output logic [7:0] y);
  intf i();
  t u(.p(i), .y(y));
endmodule
