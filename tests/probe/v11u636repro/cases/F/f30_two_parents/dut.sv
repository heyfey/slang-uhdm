module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module m1(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  child u(.i(inc(a)), .o(y));
endmodule
module m2(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  child u(.i(inc(a)), .o(y));
endmodule
module top(input logic [3:0] a, output logic [3:0] y, output logic [3:0] z);
  m1 x1(.a(a), .y(y));
  m2 x2(.a(a), .y(z));
endmodule
