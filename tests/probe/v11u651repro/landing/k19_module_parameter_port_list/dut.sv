function automatic int f0(int a);
  return a + 3;
endfunction
module top #(parameter logic [7:0] P = f0(1))(output logic [31:0] o);
  assign o = P + 0;
  logic [31:0] x;
  assign x = P;
endmodule
