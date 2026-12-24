module leaf(output logic [7:0] o);
  function automatic int f(); int b; b = 2; return b; endfunction
  localparam logic [7:0] P = f();
  assign o = 8'd0;
endmodule
module dut(output logic [7:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    leaf l (.o(y[i]));
  end
endmodule
