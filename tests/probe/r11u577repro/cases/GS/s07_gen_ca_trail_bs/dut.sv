// The same lvalue in a continuous assignment of a generate scope (control:
// the net-assignment arm).
module dut(input logic [7:0] a, output logic [15:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  if (1) begin : g1
    l_t l;
    assign l.ops[1].e[1] = a;
    assign l.ops[1].e[0] = a;
    assign l.ops[0] = '0;
    assign q = l.ops[1];
  end
endmodule
