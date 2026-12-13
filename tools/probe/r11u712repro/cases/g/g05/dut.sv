package q;
  localparam int P = 5;
endpackage
module dut (output int a [3]);
  function int f();
    f = q::P;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign a[i] = f();
  end
endmodule
