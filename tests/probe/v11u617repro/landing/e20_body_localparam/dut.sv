module dut #(parameter int N = 3) (input logic [N-1:0] s, output logic o);
  localparam int L = N + 2;
  logic [L-1:0] x;
  assign x = {2'b00, s};
  always_comb begin
    o = 1'b0;
    foreach (x[i]) o |= x[i];
  end
endmodule
