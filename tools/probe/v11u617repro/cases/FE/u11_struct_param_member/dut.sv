typedef struct packed { logic [7:0] w; logic [7:0] d; } c_t; localparam c_t CF = 16'h0403;
module dut #(parameter int N = 3) (input logic clk, input logic [CF.w-1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
