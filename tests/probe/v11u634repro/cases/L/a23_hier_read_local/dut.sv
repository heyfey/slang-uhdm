module top(input logic [3:0] din, output logic [3:0] q, output logic r);
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    always_comb begin : pr
      logic tv;
      tv = din[gi];
      q[gi] = tv;
    end
  end
  assign r = gl[1].pr.tv;
endmodule
