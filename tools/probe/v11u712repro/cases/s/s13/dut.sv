package q;
  localparam int P = 5;
endpackage
module dut (output logic [31:0] a);
  function int f(); f = q::P; endfunction
  assign a[31:0] = f();
endmodule
