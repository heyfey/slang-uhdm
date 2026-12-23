module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (input logic [7:0] i, output logic o);
  function automatic T f(T a);
    return a ^ X;
  endfunction
  assign o = ^f(i);
endmodule
module dut (input logic [7:0] i, output logic o);
  c u (.i(i), .o(o));
endmodule
