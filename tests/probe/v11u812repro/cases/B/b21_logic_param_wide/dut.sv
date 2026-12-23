module top(output int o [2]);
  localparam logic [7:0] m = 8'b1000_0110;
  for (genvar i = 0; i < 2; i++) begin : g
    localparam p = m[i*3+1] + m[2+i*5];
    assign o[i] = p;
  end
endmodule
