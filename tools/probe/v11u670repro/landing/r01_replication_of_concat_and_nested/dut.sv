module top(input logic [3:0] a, input logic [1:0] b, output logic o, output logic [5:0] p, output logic [3:0] q);
  always_comb begin
    o = {3{a}}[5];
    p = {2{a, b}}[6:1];
    q = {2{{2{b}}}}[5:2];
  end
endmodule
