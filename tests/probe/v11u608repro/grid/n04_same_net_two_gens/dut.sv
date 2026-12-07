module top (output logic [3:0] o1, o2);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [3:0] w;
    assign w = i;
  end
  assign o1 = g[0].w; assign o2 = g[1].w;
endmodule
