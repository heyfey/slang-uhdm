package pk;
  task automatic t(input logic [3:0] v, output logic [3:0] w);
    var [3:0] x;
    var signed [1:0] y;
    x = v;
    y = 2'sd1;
    w = x + 4'(y);
  endtask
endpackage
module top(input logic [3:0] a, output logic [3:0] o);
  always_comb pk::t(a, o);
endmodule
