module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (input logic [7:0] i, output logic o);
  function automatic logic f(T a);
    return a[0];
  endfunction
  assign o = ^X;
endmodule
module dut (input logic [7:0] i, output logic [1:0] o);
  c u0 (.i(i), .o(o[0]));
  c u1 (.i(i), .o(o[1]));
endmodule
