localparam AW = 16;
localparam [AW:0] MAP = {AW};
module leaf(); endmodule
module mid #(parameter logic [7:0] D = 0) ();
  if (D == 8'd16) begin : a
    leaf u();
  end
endmodule
module top();
  mid #(.D(MAP)) m();
endmodule
