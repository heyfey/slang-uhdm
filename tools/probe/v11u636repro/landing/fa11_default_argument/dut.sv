module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] inc(input logic [3:0] v, input logic [3:0] k = 4'd1);
    return v + k;
  endfunction
  child u(.i(inc(a)), .o(y));
endmodule
