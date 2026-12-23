module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module mid #(parameter int W = 4)(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  child u(.i(inc(a + W)), .o(y));
endmodule
module top(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  mid #(.W(2)) m1(.a(a), .y(y));
endmodule
