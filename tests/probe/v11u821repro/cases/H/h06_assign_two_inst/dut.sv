module leaf(output logic [7:0] o);
  function automatic int f(); int b; b = 2; return b; endfunction
  localparam logic [7:0] P = f();
  assign o = P;
endmodule
module dut(output logic [7:0] a, output logic [7:0] b);
  leaf u0 (.o(a));
  leaf u1 (.o(b));
endmodule
