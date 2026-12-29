module top(input logic clk, a, b);
  covergroup cg with function sample(bit x, logic [1:0] y);
    cx: coverpoint x;
    cy: coverpoint y;
  endgroup
  cg c = new;
  always @(posedge clk) c.sample(a, {a, b});
endmodule
