module child(input logic [3:0] i, output logic [3:0] o, output logic [3:0] p);
  assign o = i;
  assign p = ~i;
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  logic [3:0] t;
  child u(.i(inc(a)), .o(y), .p(t));
endmodule
