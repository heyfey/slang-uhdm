module sub #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
module dut (input logic [15:0] a, output logic ya);
  if (0) begin : g
    sub u (.d(a), .y(ya));
  end
  else begin : h
    assign ya = 1'b0;
  end
endmodule
