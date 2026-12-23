module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = '{7: a[0], default: a[1]};
endmodule
module dut(input logic [7:0] a, output logic [7:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.a(a), .y(y[i]));
  end
endmodule
