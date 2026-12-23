// The relay of t01 with two references in the bound ($clog2 and a sum).
module leaf #(parameter type addr_t = logic) (input addr_t a, output addr_t b);
  assign b = a;
endmodule
module mid #(parameter int unsigned W = 0, parameter int unsigned D = 2,
             type addr_t = logic [W+D-1:$clog2(D)])
  (input addr_t a_i, output addr_t b_o);
  leaf #(.addr_t(addr_t)) u (.a(a_i), .b(b_o));
endmodule
module dut (input logic [32:1] a_i, output logic [32:1] b_o);
  mid #(.W(31)) u (.a_i(a_i), .b_o(b_o));
endmodule
