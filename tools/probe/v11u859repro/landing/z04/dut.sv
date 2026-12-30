module top #(parameter W = 8);
  for (genvar i = 0; i < 2; i++) begin : a
    if (i == 0) begin : b
      wire [W-1:0] n = 4'h9;
      logic signed [3:0] s = 4'shA;
      int k = 8'd200;
    end
  end
  logic signed [7:0] t = 8'sh80;
endmodule
