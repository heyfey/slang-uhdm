// run with the command-line override p="AB" (Surelog -Pp="AB", ours -Gp="AB")
module top();
  parameter signed p = 1'b0;
  if (p == "AB") begin : g
    wire w;
  end
endmodule
