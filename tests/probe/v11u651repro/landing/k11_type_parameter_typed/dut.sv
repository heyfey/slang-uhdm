module top #(parameter type T = logic [5:0])(output logic [31:0] o);
  function automatic int f(int a);
    return a + 3;
  endfunction
  localparam T P = f(1);
  assign o = P;
endmodule
