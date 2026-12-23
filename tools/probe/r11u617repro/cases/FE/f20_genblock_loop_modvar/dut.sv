module dut #(parameter int N = 3) (input logic [N-1:0] s, output logic o);
  logic [N-1:0] x;
  assign x = s;
  if (1) begin : g
    always_comb begin
      o = 1'b0;
      foreach (x[i]) o |= x[i];
    end
  end
endmodule
