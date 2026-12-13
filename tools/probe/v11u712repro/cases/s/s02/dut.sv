package q;
  localparam int P = 5;
endpackage
module dut (output int a [2]);
  function int f();
    f = q::P;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign a[i] = f();
  end
endmodule
