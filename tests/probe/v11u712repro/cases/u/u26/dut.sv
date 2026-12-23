package q;
  localparam int P = 5;
endpackage
module dut (output logic [7:0] a);
  function int f(); f = q::P; endfunction
  assign a = f();
endmodule
