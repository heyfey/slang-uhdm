localparam AW = 16;
localparam [AW:0] MAP = {AW};
localparam UM = {4'd1};
module leaf(); endmodule
module mid #(parameter D = 0) ();
  if (D == 17'd16) begin : a
    leaf u();
  end
endmodule
module top();
  mid #(.D(MAP)) m();
endmodule
