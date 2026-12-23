package pk;
  localparam bit [1:0][2:0][2:0] T = { {3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000} };
endpackage
module sub #(parameter bit [1:0][2:0][2:0] m = '0) (output int o [3]);
  if (1) begin : g
    localparam p = m[1][0][0] + m[1][0][1];
    assign o[0] = p;
  end
endmodule
module mid #(parameter bit [1:0][2:0][2:0] m = '0) (output int o [3]);
  sub #(.m(m)) s (o);
endmodule
module top import pk::*; (output int o [3]);
  mid #(.m(T)) a (o);
endmodule
