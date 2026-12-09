module child2(input logic [3:0] i, input logic [3:0] j, output logic [3:0] o);
  assign o = i ^ j;
endmodule
module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  child2 u(.i(inc(a)), .j(inc(b)), .o(y));
endmodule
