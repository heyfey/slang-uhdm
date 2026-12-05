// The leaf instantiated inside a generate block of the middle module.
module leaf #(parameter type addr_t = logic) (input addr_t a, output logic y);
  always_comb y = ^a;
endmodule
module mid #(parameter int unsigned W = 0, type addr_t = logic [W-1:0])
  (input addr_t a_i, output logic y);
  if (W > 4) begin : g
    leaf #(.addr_t(addr_t)) u (.a(a_i), .y(y));
  end else begin : h
    assign y = 1'b0;
  end
endmodule
module dut (input logic [31:0] a_i, output logic y);
  mid #(.W(32)) u (.a_i(a_i), .y(y));
endmodule
