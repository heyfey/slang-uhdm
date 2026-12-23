package pk;
  localparam bit [1:0][3:1][2:0] T = { {3'b001, 3'b100, 3'b110}, {3'b000, 3'b000, 3'b000} };
endpackage
module sub #(parameter bit [1:0][3:1][2:0] m = '0) (output int o [3]);
  for (genvar i = 1; i < 4; i++) begin : g
    localparam p = m[1][i][2] + m[1][i][1];
    assign o[i-1] = p;
  end
endmodule
module mid #(parameter bit [1:0][3:1][2:0] m = '0) (output int o [3]);
  sub #(.m(m)) s (o);
endmodule
module top import pk::*; (output int o [3]);
  mid #(.m(T)) a (o);
endmodule
