module dut(input logic [7:0] a, output logic [7:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [7:0] t;
    assign t = '{7: a[i], default: a[1]};
  end
  assign y = g[0].t;
endmodule
