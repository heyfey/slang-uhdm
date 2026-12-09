module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  logic [7:0] yy;
  child u[1:0](.i(inc(a)), .o(yy));
  assign y = yy[3:0];
endmodule
