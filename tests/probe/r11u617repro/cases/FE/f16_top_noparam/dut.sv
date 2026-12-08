module dut (input logic [3:0] s, output logic o);
  localparam int N = 4;
  logic [N-1:0] x;
  assign x = s;
  always_comb begin
    o = 1'b0;
    foreach (x[i]) o |= x[i];
  end
endmodule
