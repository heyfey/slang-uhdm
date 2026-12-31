// run with the command-line override p="AB" (Surelog -Pp="AB", ours -Gp="AB")
`define DEF 1'b0
module top();
  parameter p = `DEF;
  if (p == "AB") begin : g
    wire w;
  end
endmodule
