module dut #(parameter type T = logic [11:0]) (input logic [31:0] a, output T y);
  function automatic T f(logic [31:0] v);
    return T'(v);
  endfunction
  assign y = f(a);
endmodule
