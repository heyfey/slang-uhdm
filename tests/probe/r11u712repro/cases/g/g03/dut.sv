package t;
  localparam int R = 5;
  function int f();
    f = R;
  endfunction
endpackage
module dut #(parameter bit E = 1) (output int a);
  if (E) begin : g
    assign a = t::f();
  end
endmodule
