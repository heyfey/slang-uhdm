module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  function logic [3:0] inc(input logic [3:0] v);
    inc = v + 1;
  endfunction
  child u(.i(inc(a)), .o(y));
endmodule
