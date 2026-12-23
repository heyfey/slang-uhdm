function automatic logic f(input logic [3:0] v, input logic [1:0] i);
  if (v[i]) return 1'b1;
  return 1'b0;
endfunction
module dut (input logic [3:0] a, input logic [1:0] b, output logic o);
  assign o = f(a, b);
endmodule
