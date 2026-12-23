function automatic logic [3:0] f;
  input logic [3:0] a;
  reg [$bits(a)-1:0] a_vec;
  f = a;
endfunction
module top(input logic [3:0] i, output logic [3:0] o);
  assign o = f(i);
endmodule
