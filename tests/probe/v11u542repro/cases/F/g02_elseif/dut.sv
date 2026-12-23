function automatic logic f(input logic a, input logic b);
  if (a) return 1'b1;
  else if (b) return 1'b0;
  else return a;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
