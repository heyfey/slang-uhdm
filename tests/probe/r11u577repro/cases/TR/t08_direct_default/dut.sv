// Control: no relay, the leaf's own default (§ tpDefaultCaLhsUnparented146).
module leaf #(parameter int W = 4, parameter type addr_t = logic [W-1:0]) (input addr_t a, output addr_t b);
  assign b = ~a;
endmodule
module dut (input logic [3:0] a_i, output logic [3:0] b_o);
  leaf u (.a(a_i), .b(b_o));
endmodule
