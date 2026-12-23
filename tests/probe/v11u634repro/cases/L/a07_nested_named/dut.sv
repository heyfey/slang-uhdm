module top(input logic [3:0] din, output logic [3:0] q);
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    always_comb begin : outer
      logic tv;
      tv = din[gi];
      begin : inner
        q[gi] = tv;
      end
    end
  end
endmodule
