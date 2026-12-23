module sub #(parameter int W = 4) (input logic [W-1:0][3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
module dut (input logic [31:0] b, input logic [15:0] a, output logic ya, output logic yb);
  sub #(.W(8)) u1 (.d(b), .y(yb));
  sub u2 (.d(a), .y(ya));
endmodule
