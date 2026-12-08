module dut #(parameter int N = 3) (input logic [N-1:0] s, output logic o);
  reg [N-1:0] x;
  always_comb x = s;
  always_comb begin
    o = 1'b0;
    foreach (x[i]) o |= x[i];
  end
endmodule
