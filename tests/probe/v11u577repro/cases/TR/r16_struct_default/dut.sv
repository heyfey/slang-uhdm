// The relayed default is a struct whose member width reads W (the law takes logic typespecs only).
module leaf #(parameter type addr_t = logic) (input addr_t a, output addr_t b);
  assign b = a;
endmodule
module mid #(parameter int unsigned W = 0, type addr_t = struct packed { logic [W-1:0] f; logic v; })
  (input addr_t a_i, output addr_t b_o);
  leaf #(.addr_t(addr_t)) u (.a(a_i), .b(b_o));
endmodule
module dut (input logic [32:0] a_i, output logic [32:0] b_o);
  mid #(.W(32)) u (.a_i(a_i), .b_o(b_o));
endmodule
