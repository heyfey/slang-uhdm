// the namesake sizes a replication fold to the imported variable
logic [3:0] w;
module top (output wire [3:0] o);
  if (1) begin : g
    wire [3:0] w;
    assign w = {4{1'b1}};
  end
  assign o = g.w;
endmodule
