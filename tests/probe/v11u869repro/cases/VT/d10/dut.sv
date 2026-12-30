module top(input logic clk, input logic [7:0] a);
  covergroup cg @(posedge clk);
    coverpoint a { wildcard bins b = {[8'd100 +/- 8'd5]}; }
  endgroup
  cg c = new;
endmodule
