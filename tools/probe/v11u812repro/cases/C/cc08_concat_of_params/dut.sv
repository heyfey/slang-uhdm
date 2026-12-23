package pk;
  localparam bit [2:0] A = 3'b001, B = 3'b100, C = 3'b110;
  localparam bit [2:0][2:0] T = {A, B, C};
endpackage
module sub #(parameter bit [2:0][2:0] m = '0) (output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[i][2] + m[i][1];
    assign o[i] = p;
  end
endmodule
module mid #(parameter bit [2:0][2:0] m = '0) (output int o [3]);
  sub #(.m(m)) s (o);
endmodule
module top import pk::*; (output int o [3]);
  mid #(.m(T)) a (o);
endmodule
