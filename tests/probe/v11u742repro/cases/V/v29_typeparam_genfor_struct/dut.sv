module leaf #(parameter type TP = logic [3:0]) (input logic [3:0] a, output logic [3:0] b);
  typedef struct packed { TP x; } r_t;
  for (genvar i = 0; i < $bits(r_t); i++) begin : g
    assign b[i] = a[i];
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
