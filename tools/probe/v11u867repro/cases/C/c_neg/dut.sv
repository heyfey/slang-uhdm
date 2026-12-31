// run with the command-line override p="AB" (Surelog -Pp="AB", ours -Gp="AB")
module top();
  parameter p = -1'b1;
  if (p == "AB") begin : g
    wire w;
  end
endmodule
