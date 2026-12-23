localparam D = 6;
module dut;
  if (1) begin : g
    function automatic int f();
      logic [D-1:0] r;
      return 1;
    endfunction
  end
endmodule
