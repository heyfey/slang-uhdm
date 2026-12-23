module leaf #(parameter type TP = logic [3:0]) (input logic [3:0] a, output logic [3:0] b);
  typedef struct packed { TP x; } r_t;
  if ($bits(r_t) == 4) begin : g
    assign b = a;
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf #(.TP(logic [3:0])) u (.a(a), .b(b));
endmodule
