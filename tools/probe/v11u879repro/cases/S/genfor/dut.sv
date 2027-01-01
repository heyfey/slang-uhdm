module top;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam [8*4:1] S = "ab";
  end
endmodule
