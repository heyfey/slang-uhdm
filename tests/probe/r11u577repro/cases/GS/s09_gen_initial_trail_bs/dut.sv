// s01 in an initial block.
module dut(output logic [15:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  if (1) begin : g1
    l_t l;
    initial begin l = '0; l.ops[1].e[1] = 8'h5; end
    assign q = l.ops[1];
  end
endmodule
