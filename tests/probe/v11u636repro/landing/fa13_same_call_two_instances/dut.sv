module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, output logic [3:0] y, output logic [3:0] z);
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  child u0(.i(inc(a)), .o(y));
  child u1(.i(inc(a)), .o(z));
endmodule
