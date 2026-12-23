module sub(input logic [3:0] d, output logic [3:0] q);
  assign q = d;
endmodule
module top(input logic [3:0] a, input logic s, output logic [3:0] o, output logic [3:0] p, output logic [3:0] q);
  localparam logic [3:0] L = {4{2'b10}}[5:2];
  function automatic logic [3:0] f(input logic [3:0] v);
    return v;
  endfunction
  assign o = f({2{a}}[5:2]);
  assign p = {2{a}}[4] ? L : ~L;
  sub u(.d({2{a}}[6:3]), .q(q));
endmodule
