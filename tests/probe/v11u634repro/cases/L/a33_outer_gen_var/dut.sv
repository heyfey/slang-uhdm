module top(input logic [3:0] din, output logic [3:0] q);
  for (genvar gi = 0; gi < 2; gi++) begin : go
    logic ov;
    assign ov = din[gi];
    for (genvar gj = 0; gj < 2; gj++) begin : gn
      always_comb begin : pr
        q[gi*2+gj] = ov;
      end
    end
  end
endmodule
