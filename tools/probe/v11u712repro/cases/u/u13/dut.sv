interface ifc #(parameter int W = 4);
  function int f(); f = W; endfunction
  int v;
  assign v = f();
endinterface
module dut (output int a);
  ifc i0 ();
  assign a = i0.v;
endmodule
