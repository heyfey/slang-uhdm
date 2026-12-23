module dut(input logic [7:0] a, output logic [31:0] o);
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
  if (1) begin : g
    assign o = f(a);
  end
endmodule
