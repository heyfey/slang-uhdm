localparam [16:0] MAP = 5;
module top();
  for (genvar i = 0; i < 3; i++) begin : g
    localparam D = MAP;
  end
endmodule
