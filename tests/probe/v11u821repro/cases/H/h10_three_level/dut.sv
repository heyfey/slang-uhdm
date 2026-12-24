module leaf(output logic [7:0] o);
  function automatic int f(); int b; b = 2; return b; endfunction
  localparam logic [7:0] P = f();
  assign o = 8'd0;
endmodule
module mid(output logic [7:0] o);
  leaf l (.o(o));
endmodule
module dut(output logic [7:0] a, output logic [7:0] b);
  mid m0 (.o(a));
  mid m1 (.o(b));
endmodule
