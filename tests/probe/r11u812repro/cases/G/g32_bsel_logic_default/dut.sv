module sub #(parameter logic [2:0] m = 3'b110) (output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[i] + m[1];
    assign o[i] = p;
  end
endmodule
module top(output int o [3]);
  sub u (o);
endmodule
