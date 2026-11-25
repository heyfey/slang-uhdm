function automatic logic f(input logic [1:0] a, input logic b);
  if (int'(a) == 1) return b;
  else return 1'b0;
endfunction
module dut (input logic [1:0] a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
