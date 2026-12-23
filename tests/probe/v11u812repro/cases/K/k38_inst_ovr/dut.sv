module sub #(parameter bit [1:0] m = 2'b00) (output int o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam p = m[1] + m[0];
    assign o[i] = p;
  end
endmodule
module top(output int o [2], output int q [2]);
  sub #(.m(2'b11)) a (o);
  sub #(.m(2'b10)) b (q);
endmodule
