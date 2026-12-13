package q;
  localparam int P = 5;
endpackage
module dut (output int a);
  function int f();
    f = q::P;
  endfunction
  if (1) begin : g
    assign a = f();
  end
endmodule
