package t;
  localparam int R = 5;
  function int f(); f = R; endfunction
endpackage
module dut (output logic [7:0] a, output logic [7:0] b);
  assign {a, b} = t::f();
endmodule
