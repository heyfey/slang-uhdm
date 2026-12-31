// run with the command-line override p="AB" (Surelog -Pp="AB", ours -Gp="AB")
module top();
  parameter p = "x";
  if (p == "AB") begin : g
    wire w;
  end
endmodule
