module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  function automatic logic [3:0] add(input logic [3:0] p, input logic [3:0] q);
    return p + q;
  endfunction
  child u(.i(add(a | b, b)), .o(y));
endmodule
