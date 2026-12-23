module top #(parameter int N = 2)(output int o);
  reg [3:0] la [N:0];
  assign o = la[0];
endmodule
