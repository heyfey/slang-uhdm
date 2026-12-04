// reference inside a generate block only
string label = "G";
module top;
  if (1) begin : g
    initial $display("%s", label);
  end
endmodule
