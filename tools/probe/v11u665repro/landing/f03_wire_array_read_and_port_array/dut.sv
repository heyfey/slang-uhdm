module top(input wire [7:0] w [4], output reg [7:0] r [4], output logic [7:0] s);
  wire [7:0] x [2];
  always_comb begin
    s = 8'd0;
    foreach (w[i]) s = s + w[i];
    foreach (x[k]) s = s ^ x[k];
    foreach (r[j]) r[j] = w[j];
  end
endmodule
