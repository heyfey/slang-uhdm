package t;
  localparam logic [7:0] R = 8'h5;
  function int f();
    f = R;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f();
endmodule
