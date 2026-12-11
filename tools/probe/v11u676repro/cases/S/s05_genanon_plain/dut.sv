module mid #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] c);
  if (1) begin : g
    struct packed { logic [3:0] a; logic [3:0] b; } j;
    always_comb j = d;
    assign c = j;
  end
endmodule
module top (input logic [7:0] d, output logic [7:0] c);
  mid u (.d(d), .c(c));
endmodule
