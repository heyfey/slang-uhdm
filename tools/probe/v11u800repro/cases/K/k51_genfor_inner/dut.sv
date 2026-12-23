module dut(input logic [7:0] a, output logic [31:0] o0, o1, o2);
  function automatic int f(logic [7:0] address);
    return 1'b1;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    logic [31:0] w;
    assign w = f(a);
  end
  assign o0 = g[0].w;
  assign o1 = g[1].w;
  assign o2 = g[2].w;
endmodule
