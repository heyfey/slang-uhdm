// run with the command-line override p='h0FF (Surelog -Pp='h0FF, ours -Gp='h0FF)
module top();
  parameter p = 1'b0;
  if (p == 'hFF) begin : g
    wire w;
  end
endmodule
