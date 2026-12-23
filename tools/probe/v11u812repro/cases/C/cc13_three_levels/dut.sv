package pk;
  localparam bit [2:0][2:0] T = {3'b001, 3'b100, 3'b110};
endpackage
module sub #(parameter bit [2:0][2:0] m = '0) (output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[i][2] + m[i][1];
    assign o[i] = p;
  end
endmodule
module mid2 #(parameter bit [2:0][2:0] m = '0) (output int o [3]);
  sub #(.m(m)) s (o);
endmodule
module mid #(parameter bit [2:0][2:0] m = '0) (output int o [3]);
  mid2 #(.m(m)) s2 (o);
endmodule
module top import pk::*; (output int o [3]);
  mid #(.m(T)) a (o);
endmodule
