module c #(parameter type T = logic [7:0], parameter T X = 8'h5) (input logic [7:0] i, output logic o);
  function automatic logic f(logic [7:0] a);
    return ^a;
  endfunction
  assign o = f(i) ^ ^X;
endmodule
module dut (input logic [7:0] i, output logic o);
  c u (.i(i), .o(o));
endmodule
