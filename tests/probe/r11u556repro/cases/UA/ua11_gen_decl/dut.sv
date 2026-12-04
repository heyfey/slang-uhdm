// a generate block declares the name; the module body reads the $unit one
int label = 5;
module top;
  if (1) begin : g
    int label = 2;
    initial $display(label);
  end
  initial $display(label);
endmodule
