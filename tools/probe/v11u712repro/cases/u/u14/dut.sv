package q;
  localparam int P = 5;
endpackage
interface ifc;
  function int f(); f = q::P; endfunction
  int v;
  assign v = f();
endinterface
module dut (output int a);
  ifc i0 ();
  assign a = i0.v;
endmodule
