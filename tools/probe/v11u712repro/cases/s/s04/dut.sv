package q;
  localparam int P = 5;
endpackage
module dut (output int a [3]);
  function int f();
    f = q::P;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    if (1) begin : h
      assign a[i] = f();
    end
  end
endmodule
