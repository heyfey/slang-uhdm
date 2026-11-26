module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int P = 3) (output logic [7:0] o);
  function automatic int f(int a); return a + 1; endfunction
  leaf u (.i(8'(P + f(2))), .o(o));
endmodule
