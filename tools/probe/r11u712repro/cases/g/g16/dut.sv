interface ifc;
  localparam int R = 5;
  function int f();
    f = R;
  endfunction
  int a;
  assign a = f();
endinterface
module dut (output int o);
  ifc i ();
  assign o = i.a;
endmodule
