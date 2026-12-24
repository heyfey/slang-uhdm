module leaf(output logic [7:0] o);
  function automatic int f(); int b; b = 2; return b; endfunction
  parameter logic [7:0] P = f();
  assign o = 8'd0;
endmodule
module dut(output logic [7:0] a, output logic [7:0] b);
  leaf u0 (.o(a));
  leaf #(.P(8'd9)) u1 (.o(b));
endmodule
