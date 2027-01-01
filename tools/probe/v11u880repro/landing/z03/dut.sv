// landing 880 z03: columns after macros with arguments, selects, inside, a hierarchical name
`define SEL(v, i) v[i]
`define W 8
module dut (input [`W-1:0] a, input [2:0] i, output y, output z, output [`W-1:0] q);
  wire [`W-1:0] m [0:3];
  assign y = `SEL(a, i) & `SEL(a, 0);
  assign z = a inside {8'd1, [8'd4:8'd9], `W};
  assign q = m[i[1:0]] + dut.m[0];
  genvar g;
  for (g = 0; g < 4; g = g + 1) begin : gen
    assign m[g] = a >> g;
  end
endmodule
