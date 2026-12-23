module dut(input logic [7:0] a, output logic [31:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  l_t l;
  task automatic t(input logic [7:0] x);
    l.ops[1].e[1] = x;
  endtask
  always_comb begin l = '0; t(a); end
  assign q = l;
endmodule
