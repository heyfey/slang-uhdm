module m #(parameter int R = 5) (output logic [7:0] a);
  function logic [7:0] f(); f = R; endfunction
  assign a = f();
endmodule
module dut (output logic [7:0] a);
  m u1 (.a(a));
endmodule
