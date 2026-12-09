module child #(parameter int W = 2) (input logic [W-1:0] i, output logic [W-1:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  child #(.W(4)) u(.i(inc(a)), .o(y));
endmodule
