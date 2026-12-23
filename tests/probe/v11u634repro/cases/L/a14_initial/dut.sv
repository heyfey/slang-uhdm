module top(output logic [3:0] q);
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    initial begin : pr
      logic tv;
      tv = 1'b1;
      q[gi] = tv;
    end
  end
endmodule
