module dut(input logic [3:0] a, output logic [3:0] y);
  let twice(x) = x + x;
  if (1) begin : g
    logic [3:0] w;
    assign w = twice(a);
  end
  assign y = g.w;
endmodule
