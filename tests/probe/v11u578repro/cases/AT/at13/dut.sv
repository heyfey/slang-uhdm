module sub #(parameter int W = 8) (input logic [4*W-1:0] a, output logic [W-1:0] y);
  for (genvar i = 0; i < 1; i++) begin : g
    always_comb y = a[i*W+:W];
  end
endmodule
module dut (input logic [15:0] a, output logic [3:0] y, output logic [7:0] z);
  sub #(.W(4)) u (.a, .y);
  sub v (.a({a, a}), .y(z));
endmodule
