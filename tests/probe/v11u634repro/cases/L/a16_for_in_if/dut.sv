module top #(parameter int EN = 1)(input logic [3:0] din, output logic [3:0] q);
  if (EN) begin : gi_
    for (genvar gi = 0; gi < 4; gi++) begin : gl
      always_comb begin : pr
        logic tv;
        tv = din[gi];
        q[gi] = tv;
      end
    end
  end
endmodule
