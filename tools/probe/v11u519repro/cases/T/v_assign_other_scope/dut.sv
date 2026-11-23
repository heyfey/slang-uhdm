module dut(output int y, output int z);
  function automatic int f(input int x);
    return x + 1;
  endfunction
  localparam int P = f(3);
  assign y = P;
  if (1) begin : g
    assign z = P;
  end
endmodule
