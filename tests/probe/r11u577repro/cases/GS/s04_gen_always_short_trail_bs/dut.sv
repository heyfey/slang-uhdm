// A path of one member ending in a bit select, in a generate scope.
module dut(input logic [7:0] a, output logic [15:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  if (1) begin : g1
    o_t l;
    always_comb begin l = '0; l.e[1] = a; end
    assign q = l;
  end
endmodule
