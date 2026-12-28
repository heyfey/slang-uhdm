module top (input logic [7:0] a, output logic [7:0] y0, y1, y2, y3, y4, y5, y6);
  function automatic logic [7:0] f(input logic [7:0] v);
    return v + 8'd1;
  endfunction
  function automatic logic [7:0] g(input int v, input logic [3:0] w);
    return v[7:0] + w;
  endfunction
  assign y0 = f(1 + 2);
  assign y1 = f((3 * 4));
  assign y2 = g(8'h1 << 2, 4'd3 - 4'd1);
  assign y3 = f(-1);
  assign y4 = f(1 ? 2 : 3);
  assign y5 = f({4'h1, 4'h2});
  generate if (1) begin : gb
    logic [7:0] t;
    assign t = f(5 + 6);
  end endgenerate
  always_comb y6 = f(7 + 8) + a;
endmodule
