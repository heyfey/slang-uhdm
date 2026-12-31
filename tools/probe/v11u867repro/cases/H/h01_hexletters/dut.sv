// run with the command-line override p='hFF (Surelog -Pp='hFF, ours -Gp='hFF)
module top();
  parameter p = 1'b0;
  if (p == 'hFF) begin : g
    wire w;
  end
endmodule
