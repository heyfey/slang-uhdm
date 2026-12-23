module dut #(parameter int N = 3) (input logic en, input logic [N-1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    if (en)
      for (int k = 0; k < 2; k++)
        foreach (s[i]) o |= s[i];
  end
endmodule
