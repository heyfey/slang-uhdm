module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  function automatic int twice(input int v);
    return v * 2;
  endfunction
  child u(.i(twice(a)), .o(y));
endmodule
